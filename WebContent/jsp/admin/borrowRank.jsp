<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>借阅排行榜 - 图书馆管理系统</title>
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
        <a href="${pageContext.request.contextPath}/admin/borrow" style="text-decoration: none;">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return" style="text-decoration: none;">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank" style="text-decoration: none; background: #f0f0f0;">借阅排行榜</a>
    </div>
    <!-- 右侧内容区：排行榜 -->
    <div class="content">
        <h3>借阅排行榜</h3>
        <!-- 筛选条件 -->
        <form action="${pageContext.request.contextPath}/admin/report/rank" method="post" style="margin-bottom: 20px;">
            <label>时间范围：</label>
            <select name="timeType" style="padding: 8px; margin-right: 10px;">
                <option value="month" ${requestScope.timeType != null && "month".equals(requestScope.timeType) ? "selected" : ""}>按月统计</option>
                <option value="quarter" ${requestScope.timeType != null && "quarter".equals(requestScope.timeType) ? "selected" : ""}>按季度统计</option>
            </select>
            <input type="submit" class="btn" value="生成报表" style="width: 120px;">
        </form>
        <!-- 双表展示 -->
        <div style="display: flex; gap: 30px; flex-wrap: wrap;">
            <!-- 高频借阅图书Top10 -->
            <div style="flex: 1; min-width: 400px; background: #fff; padding: 20px; border-radius: 8px;">
                <h4>高频借阅图书 Top 10</h4>
                <table style="width: 100%; border-collapse: collapse; margin-top: 15px;">
                    <thead>
                        <tr style="background: #f5f5f5;">
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 10%;">排名</</th>
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 40%;">书名</</th>
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 30%;">ISBN</</th>
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 20%;">借阅次数</</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            List<Object[]> bookRank = (List<Object[]>) request.getAttribute("bookRank");
                            if (bookRank != null && !bookRank.isEmpty()) {
                                for (int i = 0; i < bookRank.size(); i++) {
                                    Object[] book = bookRank.get(i);
                        %>
                        <tr>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= i + 1 %></td>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= book[0] %></td>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= book[1] %></td>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= book[2] %></td>
                        </tr>
                        <% 
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="4" style="border: 1px solid #ddd; padding: 20px; text-align: center; color: #666;">暂无数据</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <!-- 高频借阅用户Top10 -->
            <div style="flex: 1; min-width: 400px; background: #fff; padding: 20px; border-radius: 8px;">
                <h4>高频借阅用户 Top 10</h4>
                <table style="width: 100%; border-collapse: collapse; margin-top: 15px;">
                    <thead>
                        <tr style="background: #f5f5f5;">
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 10%;">排名</</th>
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 60%;">用户名</</th>
                            <<th style="border: 1px solid #ddd; padding: 10px; text-align: center; width: 30%;">借阅次数</</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            List<Object[]> userRank = (List<Object[]>) request.getAttribute("userRank");
                            if (userRank != null && !userRank.isEmpty()) {
                                for (int i = 0; i < userRank.size(); i++) {
                                    Object[] user = userRank.get(i);
                        %>
                        <tr>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= i + 1 %></td>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= user[0] %></td>
                            <td style="border: 1px solid #ddd; padding: 10px; text-align: center;"><%= user[1] %></td>
                        </tr>
                        <% 
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="3" style="border: 1px solid #ddd; padding: 20px; text-align: center; color: #666;">暂无数据</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>