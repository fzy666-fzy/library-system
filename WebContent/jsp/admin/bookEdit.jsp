<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.Book" %>
<%@ page import="java.text.SimpleDateFormat" %>
<html>
<head>
    <title>编辑图书 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/book/query" style="text-decoration: none; background: #f0f0f0;">图书查询</a>
        <a href="${pageContext.request.contextPath}/admin/user/list" style="text-decoration: none;">用户管理</a>
        <a href="${pageContext.request.contextPath}/admin/borrow" style="text-decoration: none;">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return" style="text-decoration: none;">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank" style="text-decoration: none;">借阅排行榜</a>
    </div>
    <!-- 右侧内容区：编辑表单 -->
    <div class="content">
        <h3>编辑图书</h3>
        <% 
            Book book = (Book) request.getAttribute("book");
            if (book == null) {
                response.sendRedirect(request.getContextPath() + "/book/query?msg=图书不存在");
                return;
            }
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        %>
        <!-- 编辑表单：提交到BookServlet的/edit方法 -->
        <form action="${pageContext.request.contextPath}/book/edit" method="post" class="form-container" style="width: 600px; margin: 20px 0; box-shadow: none;">
            <input type="hidden" name="bookId" value="<%= book.getId() %>">
            <div class="form-group">
                <label>ISBN（必填）</label>
                <input type="text" name="isbn" required value="<%= book.getIsbn() %>">
            </div>
            <div class="form-group">
                <label>书名（必填）</label>
                <input type="text" name="bookName" required value="<%= book.getBookName() %>">
            </div>
            <div class="form-group">
                <label>作者</label>
                <input type="text" name="author" value="<%= book.getAuthor() == null ? "" : book.getAuthor() %>">
            </div>
            <div class="form-group">
                <label>出版社</label>
                <input type="text" name="publisher" value="<%= book.getPublisher() == null ? "" : book.getPublisher() %>">
            </div>
            <div class="form-group">
                <label>出版日期</label>
                <input type="date" name="publishDate" value="<%= book.getPublishDate() != null ? sdf.format(book.getPublishDate()) : "" %>">
            </div>
            <div class="form-group">
                <label>馆藏位置</label>
                <select name="location">
                    <option value="A区" <%= "A区".equals(book.getLocation()) ? "selected" : "" %>>A区</option>
                    <option value="B区" <%= "B区".equals(book.getLocation()) ? "selected" : "" %>>B区</option>
                    <option value="C区" <%= "C区".equals(book.getLocation()) ? "selected" : "" %>>C区</option>
                </select>
            </div>
            <div class="form-group">
                <label>库存数量</label>
                <input type="number" name="stock" value="<%= book.getStock() %>" min="0" required>
            </div>
            <div class="form-group" style="display: flex; gap: 10px;">
                <input type="submit" class="btn" value="保存修改" style="width: 50%;">
                <a href="${pageContext.request.contextPath}/book/query" class="btn" style="width: 50%; background: #666; text-align: center; line-height: 30px; text-decoration: none; color: #fff; border-radius: 4px;">返回列表</a>
            </div>
            <!-- 提示信息回显 -->
            <p style="color: green; text-align: center;">${msg}</p>
        </form>
    </div>
</body>
</html>