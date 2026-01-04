<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.BorrowRecord" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>借阅记录 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="header">
        <div>欢迎您，${sessionScope.user.username}（读者）</div>
        <div><a href="${pageContext.request.contextPath}/jsp/login.jsp" style="color: #fff; text-decoration: none;">退出登录</a></div>
    </div>
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/reader/center">个人概览</a>
        <a href="${pageContext.request.contextPath}/reader/bookQuery">图书查询</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow">自助借书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record" class="active">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd">修改密码</a>
    </div>
    <!-- 右侧内容区：借阅记录 -->
    <div class="content">
        <h3>我的借阅记录</h3>
        
        <!-- 筛选条件 -->
        <div style="background: #fff; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
            <form action="${pageContext.request.contextPath}/reader/borrow/record" method="get" style="display: flex; align-items: center; gap: 15px;">
                <label style="font-weight: bold;">记录状态：</label>
                <select name="status" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                    <option value="全部" ${param.status == null || "全部".equals(param.status) ? "selected" : ""}>全部</option>
                    <option value="borrowed" ${param.status != null && "borrowed".equals(param.status) ? "selected" : ""}>未归还</option>
                    <option value="returned" ${param.status != null && "returned".equals(param.status) ? "selected" : ""}>已归还</option>
                </select>
                <input type="submit" class="btn" value="筛选" style="width: 100px;">
                <a href="${pageContext.request.contextPath}/reader/borrow/record" class="btn btn-secondary" style="width: 100px; text-align: center; text-decoration: none;">重置</a>
            </form>
        </div>
        
        <!-- 记录列表 -->
        <div style="background: #fff; padding: 20px; border-radius: 8px;">
            <% if (request.getAttribute("msg") != null) { %>
                <div class="alert alert-success">
                    <%= request.getAttribute("msg") %>
                </div>
            <% } %>
            
            <table>
                <thead>
                    <tr>
                        <th>记录ID</th>
                        <th>书名</th>
                        <th>ISBN</th>
                        <th>借出日期</th>
                        <th>应还日期</th>
                        <th>实际还书日期</th>
                        <th>逾期天数</th>
                        <th>逾期费用</th>
                        <th>状态</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<BorrowRecord> recordList = (List<BorrowRecord>) request.getAttribute("recordList");
                        if (recordList != null && !recordList.isEmpty()) {
                            for (BorrowRecord record : recordList) {
                                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                                java.util.Date today = new java.util.Date();
                                boolean isOverdue = record.getDueDate() != null && today.after(record.getDueDate()) && "borrowed".equals(record.getStatus());
                    %>
                    <tr <%= isOverdue ? "style='background: #fff9f9;'" : "" %>>
                        <td><%= record.getId() %></td>
                        <td><%= record.getBookName() %></td>
                        <td><%= record.getIsbn() %></td>
                        <td><%= record.getBorrowDate() != null ? sdf.format(record.getBorrowDate()) : "" %></td>
                        <td>
                            <% 
                                if (record.getDueDate() != null) {
                                    if (isOverdue) {
                            %>
                                <span style="color: red; font-weight: bold;"><%= sdf.format(record.getDueDate()) %></span>
                            <% 
                                    } else {
                            %>
                                <%= sdf.format(record.getDueDate()) %>
                            <% 
                                    }
                                } 
                            %>
                        </td>
                        <td>
                            <%= record.getReturnDate() != null ? sdf.format(record.getReturnDate()) : "未归还" %>
                        </td>
                        <td>
                            <% if (record.getOverdueDays() != null && record.getOverdueDays() > 0) { %>
                                <span style="color: red; font-weight: bold;"><%= record.getOverdueDays() %></span>
                            <% } else { %>
                                <%= record.getOverdueDays() != null ? record.getOverdueDays() : 0 %>
                            <% } %>
                        </td>
                        <td>
                            <% if (record.getOverdueFee() != null && record.getOverdueFee().compareTo(java.math.BigDecimal.ZERO) > 0) { %>
                                <span style="color: red; font-weight: bold;"><%= record.getOverdueFee() %>元</span>
                            <% } else { %>
                                <%= record.getOverdueFee() != null ? record.getOverdueFee() + "元" : "0元" %>
                            <% } %>
                        </td>
                        <td>
                            <% 
                                if ("borrowed".equals(record.getStatus())) {
                                    if (isOverdue) {
                            %>
                                <span style="color: red; font-weight: bold;">逾期未还</span>
                            <% 
                                    } else {
                            %>
                                <span style="color: #ff9800; font-weight: bold;">未归还</span>
                            <% 
                                    }
                                } else if ("returned".equals(record.getStatus())) {
                            %>
                                <span style="color: #4CAF50; font-weight: bold;">已归还</span>
                            <% 
                                } 
                            %>
                        </td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="9" style="padding: 40px; text-align: center; color: #666;">
                            暂无借阅记录
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <!-- 分页控件 -->
            <div class="pagination">
                <a href="#">上一页</a>
                <span class="active">1</span>
                <a href="#">2</a>
                <a href="#">3</a>
                <a href="#">下一页</a>
            </div>
        </div>
    </div>
</body>
</html>