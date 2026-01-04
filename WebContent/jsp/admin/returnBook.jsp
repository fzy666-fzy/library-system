<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.BorrowRecord" %>
<html>
<head>
    <title>还书处理 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
      
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="header">
        <div>欢迎您，${sessionScope.user.username}（管理员）</div>
        <div><a href="${pageContext.request.contextPath}/jsp/login.jsp" style="color: #fff; text-decoration: none;">退出登录</a></div>
    </div>
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/jsp/admin/main.jsp" style="text-decoration: none;">系统概览</a>
        <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp" style="text-decoration: none;">图书入库</a>
        <a href="${pageContext.request.contextPath}/book/query" style="text-decoration: none;">图书查询</a>
        <a href="${pageContext.request.contextPath}/admin/user/list" style="text-decoration: none;">用户管理</a>
        <a href="${pageContext.request.contextPath}/admin/borrow" style="text-decoration: none;">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return" style="text-decoration: none; background: #f0f0f0;">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank" style="text-decoration: none;">借阅排行榜</a>
    </div>
    <!-- 右侧内容区：还书表单 -->
    <div class="content">
        <h3>还书处理</h3>
        <div style="background: #fff; padding: 20px; border-radius: 8px; max-width: 600px;">
            <!-- 查询借阅记录 -->
            <form action="${pageContext.request.contextPath}/admin/return" method="get">
                <div class="form-group">
                    <label>借阅记录ID</label>
                    <input type="number" name="recordId" placeholder="请输入借阅记录ID" required value="${param.recordId}">
                </div>
                <div class="form-group">
                    <input type="submit" class="btn" value="查询">
                </div>
            </form>
            <!-- 借阅详情展示 -->
            <% 
                BorrowRecord record = (BorrowRecord) request.getAttribute("record");
                Integer overdueDays = (Integer) request.getAttribute("overdueDays");
                java.math.BigDecimal overdueFee = (java.math.BigDecimal) request.getAttribute("overdueFee");
            %>
            <% if (record != null) { %>
            <div style="margin-top: 20px; border-top: 1px solid #eee; padding-top: 15px;">
                <h4>借阅详情</h4>
                <p>读者ID：<%= record.getUserId() %></p>
                <p>图书ID：<%= record.getBookId() %></p>
                <p>借出日期：<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(record.getBorrowDate()) %></p>
                <p>应还日期：<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(record.getDueDate()) %></p>
                <% if (overdueDays > 0) { %>
                <p style="color: red;">逾期天数：<%= overdueDays %>天</p>
                <p style="color: red;">逾期费用：<%= overdueFee %>元（1元/天）</p>
                <% } %>
                <!-- 确认还书表单 -->
                <form action="${pageContext.request.contextPath}/admin/return" method="post" style="margin-top: 15px;">
                    <input type="hidden" name="recordId" value="<%= record.getId() %>">
                    <input type="hidden" name="overdueDays" value="<%= overdueDays %>">
                    <input type="hidden" name="overdueFee" value="<%= overdueFee %>">
                    <input type="submit" class="btn" value="确认还书" style="background: #4CAF50;">
                    <% if (overdueDays > 0) { %>
                    <button type="button" class="btn" style="background: #ff9800; margin-left: 10px;">计算逾期费用</button>
                    <% } %>
                </form>
            </div>
            <% } %>
            <!-- 提示信息 -->
            <p style="color: red; margin-top: 10px;">${msg}</p>
            <p style="color: green; margin-top: 5px;">${param.msg}</p>
        </div>
    </div>
</body>
</html>