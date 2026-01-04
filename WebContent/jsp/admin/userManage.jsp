<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<html>
<head>
    <title>用户管理 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/jsp/admin/main.jsp">系统概览</a>
        <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp">图书入库</a>
        <a href="${pageContext.request.contextPath}/book/query">图书查询</a>
        <a href="${pageContext.request.contextPath}/admin/user/list" class="active">用户管理</a>
        <a href="${pageContext.request.contextPath}/admin/borrow">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank">借阅排行榜</a>
    </div>
    <!-- 右侧内容区：查询+用户列表 -->
    <div class="content">
        <h3>用户管理</h3>
        
        <!-- 查询条件区 -->
        <div style="background: #fff; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
            <form action="${pageContext.request.contextPath}/admin/user/list" method="get" style="display: flex; flex-wrap: wrap; gap: 15px; align-items: center;">
                <div class="form-group" style="width: 200px;">
                    <label>用户名（模糊）</label>
                    <input type="text" name="username" placeholder="请输入用户名" value="${param.username}">
                </div>
                <div class="form-group" style="width: 150px;">
                    <label>角色</label>
                    <select name="role">
                        <option value="全部" ${param.role == null || "全部".equals(param.role) ? "selected" : ""}>全部</option>
                        <option value="admin" ${param.role != null && "admin".equals(param.role) ? "selected" : ""}>管理员</option>
                        <option value="reader" ${param.role != null && "reader".equals(param.role) ? "selected" : ""}>读者</option>
                    </select>
                </div>
                <div style="align-self: flex-end; margin-bottom: 10px;">
                    <input type="submit" class="btn" value="查询" style="width: 100px;">
                    <a href="${pageContext.request.contextPath}/admin/user/list" class="btn btn-secondary" style="width: 100px; text-align: center; text-decoration: none;">重置</a>
                </div>
            </form>
        </div>
        
        <!-- 用户列表区 -->
        <div style="background: #fff; padding: 20px; border-radius: 8px;">
            <% if (request.getParameter("msg") != null) { %>
                <div class="alert alert-success">
                    <%= request.getParameter("msg") %>
                </div>
            <% } %>
            
            <table>
                <thead>
                    <tr>
                        <th>用户名</th>
                        <th>真实姓名</th>
                        <th>邮箱</th>
                        <th>手机号</th>
                        <th>角色</th>
                        <th>注册时间</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<User> userList = (List<User>) request.getAttribute("userList");
                        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
                        if (userList != null && !userList.isEmpty()) {
                            for (User user : userList) {
                    %>
                    <tr>
                        <td><%= user.getUsername() %></td>
                        <td><%= user.getRealName() %></td>
                        <td><%= user.getEmail() == null ? "" : user.getEmail() %></td>
                        <td><%= user.getPhone() == null ? "" : user.getPhone() %></td>
                        <td>
                            <% if ("admin".equals(user.getRole())) { %>
                                <span style="color: #ff9800; font-weight: bold;">管理员</span>
                            <% } else { %>
                                <span style="color: #4CAF50;">读者</span>
                            <% } %>
                        </td>
                        <td><%= user.getRegisterTime() != null ? sdf.format(user.getRegisterTime()) : "" %></td>
                        <td>
                            <% if ("normal".equals(user.getStatus())) { %>
                                <span style="color: green; font-weight: bold;">正常</span>
                            <% } else { %>
                                <span style="color: red; font-weight: bold;">禁用</span>
                            <% } %>
                        </td>
                        <td style="min-width: 200px;">
                            <form action="${pageContext.request.contextPath}/admin/user/list" method="post" style="display: inline;">
                                <input type="hidden" name="userId" value="<%= user.getId() %>">
                                <input type="hidden" name="action" value="<%= "normal".equals(user.getStatus()) ? "disable" : "enable" %>">
                                <button type="submit" class="btn <%= "normal".equals(user.getStatus()) ? "btn-danger" : "btn" %>" style="width: 80px; padding: 5px; font-size: 12px;">
                                    <%= "normal".equals(user.getStatus()) ? "禁用" : "启用" %>
                                </button>
                            </form>
                            <form action="${pageContext.request.contextPath}/admin/user/list" method="post" style="display: inline; margin-left: 5px;">
                                <input type="hidden" name="userId" value="<%= user.getId() %>">
                                <input type="hidden" name="action" value="resetPwd">
                                <button type="submit" class="btn btn-warning" style="width: 80px; padding: 5px; font-size: 12px;" onclick="return confirm('确定重置密码为123456？')">
                                    重置密码
                                </button>
                            </form>
                        </td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="8" style="padding: 40px; text-align: center; color: #666;">
                            暂无符合条件的用户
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
        // 确认操作
        function confirmAction(msg) {
            return confirm(msg || "确定要执行此操作吗？");
        }
    </script>
</body>
</html>