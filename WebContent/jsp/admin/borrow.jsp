<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.User" %>
<%@ page import="com.bean.Book" %>
<html>
<head>
    <title>借书登记 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/admin/borrow" style="text-decoration: none; background: #f0f0f0;">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return" style="text-decoration: none;">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank" style="text-decoration: none;">借阅排行榜</a>
    </div>
    <!-- 右侧内容区：借书表单 -->
    <div class="content">
        <h3>借书登记</h3>
        <div style="display: flex; gap: 30px; margin-top: 20px;">
            <!-- 左侧：读者信息查询 -->
            <div style="flex: 1; background: #fff; padding: 20px; border-radius: 8px;">
                <h4>读者信息查询</h4>
                <form action="${pageContext.request.contextPath}/admin/borrow" method="post" style="margin-top: 15px;">
                    <input type="hidden" name="action" value="queryUser">
                    <div class="form-group">
                        <label>读者ID</label>
                        <input type="number" name="userId" placeholder="请输入读者ID" value="${param.userId}">
                    </div>
                    <div class="form-group">
                        <input type="submit" class="btn" value="查询">
                    </div>
                </form>
                <!-- 读者信息展示 -->
                <% User user = (User) request.getAttribute("user"); %>
                <% if (user != null) { %>
                <div style="margin-top: 20px; border-top: 1px solid #eee; padding-top: 15px;">
                    <p>用户名：<%= user.getUsername() %></p>
                    <p>真实姓名：<%= user.getRealName() %></p>
                    <p>手机号：<%= user.getPhone() %></p>
                    <p>当前借阅数：2（示例）</p>
                </div>
                <% } %>
            </div>
            <!-- 右侧：图书信息查询 -->
            <div style="flex: 1; background: #fff; padding: 20px; border-radius: 8px;">
                <h4>图书信息查询</h4>
                <form action="${pageContext.request.contextPath}/admin/borrow" method="post" style="margin-top: 15px;">
                    <input type="hidden" name="action" value="queryBook">
                    <div class="form-group">
                        <label>ISBN</label>
                        <input type="text" name="isbn" placeholder="请输入ISBN" value="${param.isbn}">
                    </div>
                    <div class="form-group">
                        <input type="submit" class="btn" value="查询">
                    </div>
                </form>
                <!-- 图书信息展示 -->
                <% Book book = (Book) request.getAttribute("book"); %>
                <% if (book != null) { %>
                <div style="margin-top: 20px; border-top: 1px solid #eee; padding-top: 15px;">
                    <p>书名：<%= book.getBookName() %></p>
                    <p>ISBN：<%= book.getIsbn() %></p>
                    <p>作者：<%= book.getAuthor() %></p>
                    <p>库存状态：<%= book.getStock() > 0 ? "可借（" + book.getStock() + "本）" : "无库存" %></p>
                </div>
                <% } %>
            </div>
        </div>
        <!-- 确认借书按钮 -->
        <% if (user != null && book != null && book.getStock() > 0) { %>
        <div style="margin-top: 20px; text-align: center;">
            <form action="${pageContext.request.contextPath}/admin/borrow" method="post">
                <input type="hidden" name="action" value="confirmBorrow">
                <input type="hidden" name="userId" value="<%= user.getId() %>">
                <input type="hidden" name="bookId" value="<%= book.getId() %>">
                <input type="hidden" name="isbn" value="<%= book.getIsbn() %>">
                <input type="submit" class="btn" value="确认借书" style="width: 200px; font-size: 16px;">
            </form>
            <p style="margin-top: 10px; color: #666;">最长借阅30天，逾期将产生费用</p>
            <p style="color: green; margin-top: 5px;">${msg}</p>
        <% } %>
    </div>
</body>
</html>