<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.BorrowRecord" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>自助还书 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/reader/center" style="text-decoration: none;">个人概览</a>
        <a href="${pageContext.request.contextPath}/reader/bookQuery" style="text-decoration: none;">图书查询</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow" style="text-decoration: none;">自助借书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn" style="text-decoration: none; background: #f0f0f0;">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record" style="text-decoration: none;">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info" style="text-decoration: none;">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd" style="text-decoration: none;">修改密码</a>
    </div>
    <!-- 右侧内容区：自助还书列表 -->
    <div class="content">
        <h3>自助还书</h3>
        <div style="background: #fff; padding: 20px; border-radius: 8px;">
            <p style="color: green; margin-bottom: 15px;">${msg}</p>
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="background: #f5f5f5;">
                        <<th style="border: 1px solid #ddd; padding: 10px; text-align: center;">借阅记录ID</</th>
                        <<th style="border: 1px solid #ddd; padding: 10px; text-align: center;">书名</</th>
                        <<th style="border: 1px solid #ddd; padding: 10px; text-align: center;">ISBN</</th>
                        <<th style="border: 1px solid #ddd; padding: 10px; text-align: center;">借出日期</</th>
                        <<th style="border: 1px solid #ddd; padding: 10px; text-align: center;">应还日期</</th>
                        <<th style="border: 1px solid #ddd; padding: 10px; text-align: center;">操作</</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<BorrowRecord> recordList = (List<BorrowRecord>) request.getAttribute("recordList");
                        if (recordList != null && !recordList.isEmpty()) {
                            for (BorrowRecord record : recordList) {
                    %>
                    <tr>
                        <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= record.getId() %></td>
                        <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= record.getBookName() %></td>
                        <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= record.getIsbn() %></td>
                        <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(record.getBorrowDate()) %></td>
                        <td style="border: 1px solid #ddd; padding: 10px; text-align: center;">
                            <% 
                                String dueDateStr = new java.text.SimpleDateFormat("yyyy-MM-dd").format(record.getDueDate());
                                java.util.Date today = new java.util.Date();
                                if (today.after(record.getDueDate())) {
                                    out.print("<span style='color: red;'>" + dueDateStr + "</span>");
                                } else {
                                    out.print(dueDateStr);
                                }
                            %>
                        </td>
                        <td style="border: 1px solid #ddd; padding: 10px; text-align: center;">
                            <form action="${pageContext.request.contextPath}/reader/borrow/selfReturn/confirm" method="post" style="display: inline;">
                                <input type="hidden" name="recordId" value="<%= record.getId() %>">
                                <button type="submit" class="btn" style="width: 80px; background: #4CAF50; border: none;" onclick="return confirm('确定归还该图书吗？')">
                                    确认还书
                                </button>
                            </form>
                        </td>
                    </tr>
                    <% 
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" style="border: 1px solid #ddd; padding: 20px; text-align: center; color: #666;">暂无未归还的图书</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>