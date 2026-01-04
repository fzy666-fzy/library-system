<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>修改密码 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/reader/info" style="text-decoration: none;">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd" style="text-decoration: none; background: #f0f0f0;">修改密码</a>
    </div>
    <!-- 右侧内容区：密码修改 -->
    <div class="content">
        <h3>修改密码</h3>
        <div style="background: #fff; padding: 20px; border-radius: 8px; max-width: 500px;">
            <!-- 密码修改表单 -->
            <form action="${pageContext.request.contextPath}/reader/pwd" method="post">
                <div class="form-group">
                    <label>原密码</label>
                    <input type="password" name="oldPwd" required placeholder="请输入原密码">
                </div>
                <div class="form-group">
                    <label>新密码</label>
                    <input type="password" name="newPwd" required placeholder="请输入新密码（不少于6位）">
                </div>
                <div class="form-group">
                    <label>确认新密码</label>
                    <input type="password" name="reNewPwd" required placeholder="请再次输入新密码">
                </div>
                <div class="form-group">
                    <input type="submit" class="btn" value="确认修改">
                </div>
            </form>
            <!-- 提示信息 -->
            <p style="color: red; text-align: center; margin-top: 15px;">${msg}</p>
            <p style="color: green; text-align: center; margin-top: 5px;">${successMsg}</p>
        </div>
    </div>
</body>
</html>