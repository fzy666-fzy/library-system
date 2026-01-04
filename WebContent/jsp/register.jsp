<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>注册 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="form-container">
        <h2>读者注册</h2>
        <!-- 注册表单：提交到RegisterServlet -->
        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" name="username" required placeholder="请输入用户名">
            </div>
            <div class="form-group">
                <label>密码</label>
                <input type="password" name="password" required placeholder="请输入密码">
            </div>
            <div class="form-group">
                <label>确认密码</label>
                <input type="password" name="repassword" required placeholder="请再次输入密码">
            </div>
            <div class="form-group">
                <label>邮箱</label>
                <input type="email" name="email" required placeholder="请输入邮箱">
            </div>
            <div class="form-group">
                <label>手机号</label>
                <input type="tel" name="phone" required placeholder="请输入手机号">
            </div>
            <div class="form-group">
                <label>真实姓名</label>
                <input type="text" name="realName" required placeholder="请输入真实姓名">
            </div>
            <div class="form-group">
                <input type="submit" class="btn" value="注册">
            </div>
            <div class="form-footer">
                <a href="${pageContext.request.contextPath}/login">返回登录</a>
            </div>
        </form>
        <!-- 提示信息回显 -->
        <p style="color: red; text-align: center; margin-top: 10px;">${msg}</p>
    </div>
    <!-- 底部版权信息 -->
    <div style="text-align: center; margin-top: 20px; color: #666;">
        © 2026 图书馆管理系统 版权所有
    </div>
</body>
</html>