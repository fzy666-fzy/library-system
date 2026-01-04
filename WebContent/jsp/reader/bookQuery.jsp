<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.Book" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>图书查询 - 图书馆管理系统</title>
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
        .borrow-btn {
            padding: 6px 12px;
            background: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            text-decoration: none;
            display: inline-block;
        }
        .borrow-btn:hover {
            background: #45a049;
        }
        .borrow-btn:disabled {
            background: #cccccc;
            cursor: not-allowed;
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
        <div>欢迎您，${sessionScope.user.username}（读者）</div>
        <div>
            <a href="${pageContext.request.contextPath}/reader/center" style="color: #fff; text-decoration: none; margin-right: 10px;">个人中心</a>
            <a href="${pageContext.request.contextPath}/login?action=logout" style="color: #fff; text-decoration: none;">退出登录</a>
        </div>
    </div>
    
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/reader/center">个人概览</a>
        <a href="${pageContext.request.contextPath}/reader/bookQuery" class="active">图书查询</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow">自助借书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd">修改密码</a>
    </div>
    
    <!-- 右侧内容区：查询+结果 -->
    <div class="content">
        <h3>图书查询</h3>
        
        <!-- 查询条件区 -->
        <div class="search-form">
            <form action="${pageContext.request.contextPath}/reader/bookQuery" method="get">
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
                </div>
            </form>
        </div>
        
        <!-- 结果展示区 -->
        <div>
            <%-- 显示消息 --%>
            <c:if test="${not empty msg}">
                <div class="alert alert-success">${msg}</div>
            </c:if>
            
            <c:if test="${not empty errorMsg}">
                <div class="alert alert-error">${errorMsg}</div>
            </c:if>
            
            <table class="book-table">
                <thead>
                    <tr>
                        <th width="15%">ISBN</th>
                        <th width="25%">书名</th>
                        <th width="15%">作者</th>
                        <th width="15%">出版社</th>
                        <th width="10%">馆藏位置</th>
                        <th width="10%">库存状态</th>
                        <th width="10%">操作</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<Book> bookList = (List<Book>) request.getAttribute("bookList");
                        if (bookList != null && !bookList.isEmpty()) {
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
                                <span class="status-available">可借（<%= book.getStock() %>本）</span>
                            <% } else { %>
                                <span class="status-unavailable">无库存</span>
                            <% } %>
                        </td>
                        <td>
                            <% if (book.getStock() > 0) { %>
                                <form action="${pageContext.request.contextPath}/reader/borrow/selfBorrow" method="post" style="display: inline;">
                                    <input type="hidden" name="isbn" value="<%= book.getIsbn() %>">
                                    <button type="submit" class="borrow-btn">借阅</button>
                                </form>
                            <% } else { %>
                                <button class="borrow-btn" disabled>不可借</button>
                            <% } %>
                        </td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="7" class="no-data">
                            <% if (request.getParameter("isbn") != null || 
                                    request.getParameter("bookName") != null || 
                                    request.getParameter("author") != null) { 
                            %>
                                未找到符合条件的图书
                            <% } else { %>
                                暂无图书数据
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
        
        // 借阅按钮确认
        document.addEventListener('click', function(e) {
            if (e.target.classList.contains('borrow-btn') && !e.target.disabled) {
                if (!confirm('确定要借阅这本书吗？')) {
                    e.preventDefault();
                }
            }
        });
    </script>
</body>
</html>