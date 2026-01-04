<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.Book" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>图书查询 - 管理员</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .search-form {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 0 5px rgba(0,0,0,0.05);
        }
        .search-row {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 10px;
        }
        .search-field {
            flex: 1;
            min-width: 200px;
        }
        .book-table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 0 5px rgba(0,0,0,0.05);
        }
        .book-table th {
            background: #f5f5f5;
            padding: 12px 10px;
            text-align: center;
            font-weight: bold;
            color: #333;
            border-bottom: 2px solid #ddd;
        }
        .book-table td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }
        .book-table tr:hover {
            background: #f9f9f9;
        }
        .status-available {
            color: #4CAF50;
            font-weight: bold;
        }
        .status-unavailable {
            color: #f44336;
            font-weight: bold;
        }
        .action-btn {
            padding: 5px 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            text-decoration: none;
            display: inline-block;
            margin: 0 3px;
        }
        .btn-edit {
            background: #ff9800;
            color: white;
        }
        .btn-delete {
            background: #f44336;
            color: white;
        }
        .no-data {
            padding: 40px;
            text-align: center;
            color: #666;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="header">
        <div>欢迎您，${sessionScope.user.username}（管理员）</div>
        <div>
            <a href="${pageContext.request.contextPath}/jsp/admin/main.jsp" style="color: #fff; text-decoration: none; margin-right: 10px;">首页</a>
            <a href="${pageContext.request.contextPath}/admin/user/list" style="color: #fff; text-decoration: none; margin-right: 10px;">用户管理</a>
            <a href="${pageContext.request.contextPath}/login?action=logout" style="color: #fff; text-decoration: none;">退出登录</a>
        </div>
    </div>
    
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/jsp/admin/main.jsp">系统概览</a>
        <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp">图书入库</a>
        <a href="${pageContext.request.contextPath}/book/query" class="active">图书查询</a>
        <a href="${pageContext.request.contextPath}/admin/user/list">用户管理</a>
        <a href="${pageContext.request.contextPath}/admin/borrow">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank">借阅排行榜</a>
    </div>
    
    <!-- 右侧内容区：查询+结果 -->
    <div class="content">
        <h3>图书查询（管理员）</h3>
        
        <!-- 查询条件区 -->
        <div class="search-form">
            <form action="${pageContext.request.contextPath}/book/query" method="get">
                <div class="search-row">
                    <div class="search-field">
                        <label>ISBN</label>
                        <input type="text" name="isbn" placeholder="请输入ISBN" value="${param.isbn}">
                    </div>
                    <div class="search-field">
                        <label>书名</label>
                        <input type="text" name="bookName" placeholder="请输入书名" value="${param.bookName}">
                    </div>
                    <div class="search-field">
                        <label>作者</label>
                        <input type="text" name="author" placeholder="请输入作者" value="${param.author}">
                    </div>
                    <div class="search-field">
                        <label>出版社</label>
                        <input type="text" name="publisher" placeholder="请输入出版社" value="${param.publisher}">
                    </div>
                    <div class="search-field">
                        <label>馆藏位置</label>
                        <select name="location">
                            <option value="">全部</option>
                            <option value="A区" ${param.location == 'A区' ? 'selected' : ''}>A区</option>
                            <option value="B区" ${param.location == 'B区' ? 'selected' : ''}>B区</option>
                            <option value="C区" ${param.location == 'C区' ? 'selected' : ''}>C区</option>
                        </select>
                    </div>
                </div>
                <div style="margin-top: 15px;">
                    <button type="submit" class="btn">查询</button>
                    <button type="reset" class="btn btn-secondary" style="margin-left: 10px;">重置</button>
                    <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp" class="btn" style="margin-left: 10px;">添加图书</a>
                </div>
            </form>
        </div>
        
        <!-- 结果展示区 -->
        <div>
            <%-- 显示消息 --%>
            <% if (request.getParameter("msg") != null) { %>
                <div class="alert alert-success" style="margin-bottom: 15px;">
                    <%= request.getParameter("msg") %>
                </div>
            <% } %>
            
            <table class="book-table">
                <thead>
                    <tr>
                        <th width="12%">ISBN</th>
                        <th width="20%">书名</th>
                        <th width="12%">作者</th>
                        <th width="15%">出版社</th>
                        <th width="8%">馆藏位置</th>
                        <th width="8%">库存</th>
                        <th width="10%">入库时间</th>
                        <th width="15%">操作</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<Book> bookList = (List<Book>) request.getAttribute("bookList");
                        if (bookList != null && !bookList.isEmpty()) {
                            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                            for (Book book : bookList) {
                    %>
                    <tr>
                        <td><%= book.getIsbn() %></td>
                        <td><%= book.getBookName() %></td>
                        <td><%= book.getAuthor() == null ? "-" : book.getAuthor() %></td>
                        <td><%= book.getPublisher() == null ? "-" : book.getPublisher() %></td>
                        <td><%= book.getLocation() == null ? "-" : book.getLocation() %></td>
                        <td>
                            <% if (book.getStock() > 0) { %>
                                <span class="status-available"><%= book.getStock() %></span>
                            <% } else { %>
                                <span class="status-unavailable">0</span>
                            <% } %>
                        </td>
                        <td><%= book.getCreateTime() != null ? sdf.format(book.getCreateTime()) : "-" %></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/book/edit?bookId=<%= book.getId() %>" class="action-btn btn-edit">编辑</a>
                            <form action="${pageContext.request.contextPath}/book/delete" method="get" style="display: inline;">
                                <input type="hidden" name="bookId" value="<%= book.getId() %>">
                                <button type="submit" class="action-btn btn-delete" onclick="return confirm('确定删除这本书吗？')">删除</button>
                            </form>
                        </td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="8" class="no-data">
                            <% if (request.getParameter("isbn") != null || 
                                    request.getParameter("bookName") != null || 
                                    request.getParameter("author") != null) { 
                            %>
                                未找到符合条件的图书
                            <% } else { %>
                                暂无图书数据，请先<a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp">添加图书</a>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <!-- 分页控件 -->
            <div class="pagination">
                <a href="#">上一页</a>
                <span class="active">1</span>
                <a href="#">2</a>
                <a href="#">3</a>
                <a href="#">下一页</a>
            </div>
        </div>
    </div>
    
    <script>
        // 表单验证
        document.querySelector('form').addEventListener('submit', function(e) {
            var inputs = this.querySelectorAll('input[type="text"]');
            var hasValue = false;
            
            for (var i = 0; i < inputs.length; i++) {
                if (inputs[i].value.trim() !== '') {
                    hasValue = true;
                    break;
                }
            }
            
            if (!hasValue && document.querySelector('select[name="location"]').value === '') {
                alert('请输入至少一个查询条件');
                e.preventDefault();
                return false;
            }
        });
    </script>
</body>
</html>