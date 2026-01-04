<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>登录 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="form-container">
        <h2>图书馆管理系统</h2>
        <!-- 登录表单：提交到LoginServlet -->
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" name="username" required placeholder="请输入用户名">
            </div>
            <div class="form-group">
                <label>密码</label>
                <input type="password" name="password" required placeholder="请输入密码">
            </div>
            <div class="form-group">
                <label>角色</label>
                <select name="role" required>
                    <option value="admin">管理员</option>
                    <option value="reader">读者</option>
                </select>
            </div>
            <div class="form-group">
                <input type="submit" class="btn" value="登录">
            </div>
            <div class="form-footer">
                <a href="${pageContext.request.contextPath}/register">去注册</a>
            </div>
        </form>
        <!-- 提示信息回显 -->
        <p style="color: red; text-align: center; margin-top: 10px;">${msg}</p>
        <p style="color: green; text-align: center;">${param.msg}</p>
    </div>
    <!-- 底部版权信息 -->
    <div style="text-align: center; margin-top: 20px; color: #666;">
        © 2026 图书馆管理系统 版权所有
    </div>
</body>
</html>