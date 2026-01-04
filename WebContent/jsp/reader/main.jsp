<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %> <!-- 强制开启EL -->
<%@ page import="com.bean.User" %>
<%@ page import="com.bean.BorrowRecord" %>
<html>
<head>
    <title>读者首页 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- 顶部导航栏（这里用EL的sessionScope是对的） -->
    <div class="header">
        <div>欢迎您，${sessionScope.user.username}（读者）</div>
        <div><a href="${pageContext.request.contextPath}/jsp/login.jsp" style="color: #fff; text-decoration: none;">退出登录</a></div>
    </div>
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/reader/center" style="text-decoration: none; background: #f0f0f0;">个人概览</a>
        <a href="${pageContext.request.contextPath}/reader/bookQuery" style="text-decoration: none;">图书查询</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow" style="text-decoration: none;">自助借书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn" style="text-decoration: none;">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record" style="text-decoration: none;">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info" style="text-decoration: none;">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd" style="text-decoration: none;">修改密码</a>
    </div>
    <!-- 右侧内容区：个人概览 -->
    <div class="content">
        <h3>个人概览</h3>
        <!-- 个人信息卡片（修正Scriptlet中的sessionScope） -->
        <div style="background: #fff; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
            <div style="display: flex; gap: 30px; align-items: center;">
                <div style="width: 100px; height: 100px; background: #f5f5f5; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 30px; color: #666;">
                    <% 
                        // Scriptlet里用Java的session对象获取user（替代EL的sessionScope）
                        User user = (User) session.getAttribute("user");
                        out.print(user.getUsername().charAt(0));
                    %>
                </div>
                <div>
                    <h4><%= user.getRealName() %></h4>
                    <p>用户名：<%= user.getUsername() %></p>
                    <p>邮箱：<%= user.getEmail() %></p>
                    <p>手机号：<%= user.getPhone() %></p>
                </div>
            </div>
        </div>
        <!-- 借阅状态卡片 -->
        <div style="display: flex; gap: 20px; margin-bottom: 20px; flex-wrap: wrap;">
            <div class="stat-card">
                <div class="card-title">当前借阅数</div>
                <div class="card-value"><%= request.getAttribute("unreturnedCount") %></div>
            </div>
            <div class="stat-card">
                <div class="card-title">历史借阅数</div>
                <div class="card-value">12</div> <!-- 示例数据 -->
            </div>
            <div class="stat-card">
                <div class="card-title">逾期未还数</div>
                <div class="card-value">0</div> <!-- 示例数据 -->
            </div>
        </div>
        <!-- 未还书提醒 -->
        <% BorrowRecord latestRecord = (BorrowRecord) request.getAttribute("latestRecord"); %>
        <% if (latestRecord != null) { %>
        <div style="background: #fff; padding: 20px; border-radius: 8px; border-left: 4px solid #ff9800;">
            <h4>未还书提醒</h4>
            <table style="width: 100%; border-collapse: collapse; margin-top: 10px;">
                <tr style="border-bottom: 1px solid #eee;">
                    <td style="padding: 10px; width: 30%;">书名</td>
                    <td style="padding: 10px;"><%= latestRecord.getBookName() %></td>
                </tr>
                <tr style="border-bottom: 1px solid #eee;">
                    <td style="padding: 10px;">ISBN</td>
                    <td style="padding: 10px;"><%= latestRecord.getIsbn() %></td>
                </tr>
                <tr style="border-bottom: 1px solid #eee;">
                    <td style="padding: 10px;">借出日期</td>
                    <td style="padding: 10px;"><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(latestRecord.getBorrowDate()) %></td>
                </tr>
                <tr>
                    <td style="padding: 10px; color: red;">应还日期</td>
                    <td style="padding: 10px; color: red;"><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(latestRecord.getDueDate()) %></td>
                </tr>
            </table>
        </div>
        <% } %>
    </div>
    <!-- 卡片样式复用 -->
    <style>
        .stat-card {
            width: 200px;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 0 5px rgba(0,0,0,0.1);
        }
        .card-title {
            color: #666;
            font-size: 16px;
            margin-bottom: 10px;
        }
        .card-value {
            font-size: 28px;
            color: #4CAF50;
            font-weight: bold;
        }
    </style>
</body>
</html>