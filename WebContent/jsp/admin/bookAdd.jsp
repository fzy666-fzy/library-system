<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>图书入库 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp" style="text-decoration: none; background: #f0f0f0;">图书入库</a>
        <a href="${pageContext.request.contextPath}/book/query" style="text-decoration: none;">图书查询</a>
        <a href="${pageContext.request.contextPath}/admin/user/list" style="text-decoration: none;">用户管理</a>
        <a href="${pageContext.request.contextPath}/admin/borrow" style="text-decoration: none;">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return" style="text-decoration: none;">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank" style="text-decoration: none;">借阅排行榜</a>
    </div>
    <!-- 右侧内容区：入库表单 -->
    <div class="content">
        <h3>图书入库</h3>
        <!-- 入库表单：提交到BookServlet的/add方法 -->
        <form action="${pageContext.request.contextPath}/book/add" method="post" class="form-container" style="width: 600px; margin: 20px 0; box-shadow: none;">
            <div class="form-group">
                <label>ISBN（必填）</label>
                <input type="text" name="isbn" required placeholder="请输入ISBN">
            </div>
            <div class="form-group">
                <label>书名（必填）</label>
                <input type="text" name="bookName" required placeholder="请输入书名">
            </div>
            <div class="form-group">
                <label>作者</label>
                <input type="text" name="author" placeholder="请输入作者">
            </div>
            <div class="form-group">
                <label>出版社</label>
                <input type="text" name="publisher" placeholder="请输入出版社">
            </div>
            <div class="form-group">
                <label>出版日期</label>
                <input type="date" name="publishDate">
            </div>
            <div class="form-group">
                <label>馆藏位置</label>
                <select name="location">
                    <option value="A区">A区</option>
                    <option value="B区">B区</option>
                    <option value="C区">C区</option>
                </select>
            </div>
            <div class="form-group">
                <label>库存数量</label>
                <input type="number" name="stock" value="1" min="1" required placeholder="请输入库存数量">
            </div>
            <div class="form-group">
                <label>封面图片上传（可选）</label>
                <input type="file" name="coverImage" accept="image/*">
            </div>
            <div class="form-group" style="display: flex; gap: 10px;">
                <input type="submit" class="btn" value="提交入库" style="width: 50%;">
                <input type="reset" class="btn" value="重置表单" style="width: 50%; background: #666;">
            </div>
            <!-- 提示信息回显 -->
            <p style="color: green; text-align: center;">${msg}</p>
        </form>
    </div>
</body>
</html>