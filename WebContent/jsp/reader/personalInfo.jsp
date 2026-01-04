<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.User" %>
<html>
<head>
    <title>个人信息 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn" style="text-decoration: none;">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record" style="text-decoration: none;">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info" style="text-decoration: none; background: #f0f0f0;">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd" style="text-decoration: none;">修改密码</a>
    </div>
    <!-- 右侧内容区：个人信息修改 -->
    <div class="content">
        <h3>个人信息</h3>
        <div style="background: #fff; padding: 20px; border-radius: 8px; max-width: 600px;">
            <% User user = (User) request.getAttribute("user"); %>
            <% if (user == null) { user = (User) session.getAttribute("user"); } %>
            <!-- 信息修改表单 -->
            <form action="${pageContext.request.contextPath}/reader/info" method="post">
                <div class="form-group">
                    <label>用户名（不可修改）</label>
                    <input type="text" value="<%= user.getUsername() %>" disabled style="background: #f5f5f5;">
                </div>
                <div class="form-group">
                    <label>真实姓名</label>
                    <input type="text" name="realName" required value="<%= user.getRealName() %>">
                </div>
                <div class="form-group">
                    <label>邮箱</label>
                    <input type="email" name="email" required value="<%= user.getEmail() %>">
                </div>
                <div class="form-group">
                    <label>手机号</label>
                    <input type="tel" name="phone" required value="<%= user.getPhone() %>">
                </div>
                <div class="form-group">
                    <input type="submit" class="btn" value="保存修改">
                </div>
            </form>
            <!-- 提示信息 -->
            <p style="color: green; text-align: center; margin-top: 15px;">${msg}</p>
        </div>
    </div>
</body>
</html>