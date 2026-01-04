<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>自助借书 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow" style="text-decoration: none; background: #f0f0f0;">自助借书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn" style="text-decoration: none;">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record" style="text-decoration: none;">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info" style="text-decoration: none;">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd" style="text-decoration: none;">修改密码</a>
    </div>
    <!-- 右侧内容区：自助借书表单 -->
    <div class="content">
        <h3>自助借书</h3>
        <div style="background: #fff; padding: 20px; border-radius: 8px; max-width: 500px;">
            <!-- 借书表单 -->
            <form action="${pageContext.request.contextPath}/reader/borrow/selfBorrow/confirm" method="post">
                <div class="form-group">
                    <label>图书ISBN</label>
                    <input type="text" name="isbn" required placeholder="请输入要借阅图书的ISBN">
                </div>
                <div class="form-group">
                    <input type="submit" class="btn" value="确认借书">
                </div>
            </form>
            <!-- 提示信息 -->
            <p style="color: green; text-align: center; margin-top: 15px;">${msg}</p>
            <p style="color: red; text-align: center; margin-top: 5px;">${errorMsg}</p>
            <!-- 借阅规则 -->
            <div style="margin-top: 20px; border-top: 1px solid #eee; padding-top: 15px; color: #666;">
                <p>• 最长借阅期限：30天</p>
                <p>• 逾期费用：1元/天</p>
                <p>• 每账号最多同时借阅5本图书</p>
            </div>
        </div>
    </div>
</body>
</html>