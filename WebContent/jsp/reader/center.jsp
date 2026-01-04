<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.User" %>
<%@ page import="com.bean.BorrowRecord" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>读者中心 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .user-info-card {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 0 5px rgba(0,0,0,0.05);
        }
        .user-avatar {
            width: 80px;
            height: 80px;
            background: #4CAF50;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 30px;
            font-weight: bold;
            margin-right: 20px;
        }
        .user-details {
            flex: 1;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        .stat-item {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 5px rgba(0,0,0,0.05);
            text-align: center;
        }
        .stat-value {
            font-size: 28px;
            font-weight: bold;
            color: #4CAF50;
            margin-bottom: 5px;
        }
        .stat-label {
            color: #666;
            font-size: 14px;
        }
        .borrow-alert {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            border-left: 4px solid #ff9800;
            margin-bottom: 20px;
            box-shadow: 0 0 5px rgba(0,0,0,0.05);
        }
        .alert-title {
            color: #ff9800;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .book-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 10px;
        }
        .book-detail {
            padding: 5px 0;
            border-bottom: 1px solid #eee;
        }
        .book-detail-label {
            color: #666;
            font-weight: bold;
        }
        .book-detail-value {
            color: #333;
        }
        .overdue {
            color: #f44336 !important;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="header">
        <div>欢迎您，${sessionScope.user.username}（读者）</div>
        <div>
            <a href="${pageContext.request.contextPath}/reader/bookQuery" style="color: #fff; text-decoration: none; margin-right: 10px;">图书查询</a>
            <a href="${pageContext.request.contextPath}/login?action=logout" style="color: #fff; text-decoration: none;">退出登录</a>
        </div>
    </div>
    
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/reader/center" class="active">个人概览</a>
        <a href="${pageContext.request.contextPath}/reader/bookQuery">图书查询</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow">自助借书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn">自助还书</a>
        <a href="${pageContext.request.contextPath}/reader/borrow/record">借阅记录</a>
        <a href="${pageContext.request.contextPath}/reader/info">个人信息</a>
        <a href="${pageContext.request.contextPath}/reader/pwd">修改密码</a>
    </div>
    
    <!-- 右侧内容区 -->
    <div class="content">
        <h3>个人概览</h3>
        
        <% 
            User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            Integer unreturnedCount = (Integer) request.getAttribute("unreturnedCount");
            BorrowRecord latestRecord = (BorrowRecord) request.getAttribute("latestRecord");
            unreturnedCount = unreturnedCount != null ? unreturnedCount : 0;
        %>
        
        <!-- 个人信息卡片 -->
        <div class="user-info-card" style="display: flex; align-items: center;">
            <div class="user-avatar">
                <%= user.getUsername().charAt(0) %>
            </div>
            <div class="user-details">
                <h3 style="margin: 0 0 10px 0;"><%= user.getRealName() %></h3>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 10px;">
                    <div>
                        <span style="color: #666;">用户名：</span>
                        <span style="font-weight: bold;"><%= user.getUsername() %></span>
                    </div>
                    <div>
                        <span style="color: #666;">邮箱：</span>
                        <span><%= user.getEmail() == null ? "未设置" : user.getEmail() %></span>
                    </div>
                    <div>
                        <span style="color: #666;">手机号：</span>
                        <span><%= user.getPhone() == null ? "未设置" : user.getPhone() %></span>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 借阅统计 -->
        <div class="stats-grid">
            <div class="stat-item">
                <div class="stat-value"><%= unreturnedCount %></div>
                <div class="stat-label">当前借阅数</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">12</div>
                <div class="stat-label">历史借阅数</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">0</div>
                <div class="stat-label">逾期未还数</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">0</div>
                <div class="stat-label">逾期费用</div>
            </div>
        </div>
        
        <!-- 未还书提醒 -->
        <% if (latestRecord != null) { 
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
            java.util.Date today = new java.util.Date();
            boolean isOverdue = latestRecord.getDueDate() != null && today.after(latestRecord.getDueDate());
        %>
        <div class="borrow-alert">
            <div class="alert-title">📚 未还书提醒</div>
            <div class="book-details">
                <div class="book-detail">
                    <span class="book-detail-label">书名：</span>
                    <span class="book-detail-value"><%= latestRecord.getBookName() %></span>
                </div>
                <div class="book-detail">
                    <span class="book-detail-label">ISBN：</span>
                    <span class="book-detail-value"><%= latestRecord.getIsbn() %></span>
                </div>
                <div class="book-detail">
                    <span class="book-detail-label">借出日期：</span>
                    <span class="book-detail-value"><%= sdf.format(latestRecord.getBorrowDate()) %></span>
                </div>
                <div class="book-detail">
                    <span class="book-detail-label">应还日期：</span>
                    <span class="book-detail-value <%= isOverdue ? "overdue" : "" %>">
                        <%= sdf.format(latestRecord.getDueDate()) %>
                        <% if (isOverdue) { %>
                            <span style="color: #f44336; font-size: 12px;">（已逾期）</span>
                        <% } %>
                    </span>
                </div>
            </div>
            <div style="margin-top: 15px;">
                <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn" class="btn" style="padding: 8px 16px; font-size: 14px;">立即还书</a>
            </div>
        </div>
        <% } %>
        
        <!-- 快速操作 -->
        <div style="background: #fff; padding: 20px; border-radius: 8px; margin-top: 20px;">
            <h4 style="margin-top: 0;">快速操作</h4>
            <div style="display: flex; gap: 15px; flex-wrap: wrap;">
                <a href="${pageContext.request.contextPath}/reader/bookQuery" class="btn" style="flex: 1; min-width: 150px; text-align: center;">查找图书</a>
                <a href="${pageContext.request.contextPath}/reader/borrow/selfBorrow" class="btn" style="flex: 1; min-width: 150px; text-align: center;">借阅图书</a>
                <a href="${pageContext.request.contextPath}/reader/borrow/selfReturn" class="btn" style="flex: 1; min-width: 150px; text-align: center;">归还图书</a>
                <a href="${pageContext.request.contextPath}/reader/info" class="btn btn-secondary" style="flex: 1; min-width: 150px; text-align: center;">修改信息</a>
            </div>
        </div>
    </div>
</body>
</html>