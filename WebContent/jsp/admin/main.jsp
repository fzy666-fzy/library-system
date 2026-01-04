<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.User" %>
<html>
<head>
    <title>管理员首页 - 图书馆管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .dashboard-card {
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }
        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }
        .card-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: #4CAF50;
        }
        .card-title {
            color: #333;
            font-size: 18px;
            margin-bottom: 10px;
            font-weight: bold;
        }
        .card-value {
            font-size: 32px;
            color: #4CAF50;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .card-subtitle {
            color: #666;
            font-size: 14px;
        }
        .welcome-section {
            background: linear-gradient(135deg, #4CAF50, #45a049);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .welcome-title {
            font-size: 24px;
            margin-bottom: 10px;
        }
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 30px;
        }
        .quick-action-btn {
            background: #fff;
            border: 2px solid #4CAF50;
            color: #4CAF50;
            padding: 15px;
            border-radius: 8px;
            text-decoration: none;
            text-align: center;
            font-weight: bold;
            transition: all 0.3s;
        }
        .quick-action-btn:hover {
            background: #4CAF50;
            color: white;
        }
    </style>
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="header">
        <div>欢迎您，${sessionScope.user.username}（管理员）</div>
        <div>
            <a href="${pageContext.request.contextPath}/admin/main" style="color: #fff; text-decoration: none; margin-right: 10px;">首页</a>
            <a href="${pageContext.request.contextPath}/admin/user/list" style="color: #fff; text-decoration: none; margin-right: 10px;">用户管理</a>
            <a href="${pageContext.request.contextPath}/login?action=logout" style="color: #fff; text-decoration: none;">退出登录</a>
        </div>
    </div>
    
    <!-- 左侧菜单栏 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/admin/main" class="active">系统概览</a>
        <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp">图书入库</a>
        <a href="${pageContext.request.contextPath}/book/query">图书查询</a>
        <a href="${pageContext.request.contextPath}/admin/user/list">用户管理</a>
        <a href="${pageContext.request.contextPath}/admin/borrow">借书登记</a>
        <a href="${pageContext.request.contextPath}/admin/return">还书处理</a>
        <a href="${pageContext.request.contextPath}/admin/report/rank">借阅排行榜</a>
    </div>
    
    <!-- 右侧内容区 -->
    <div class="content">
        <!-- 欢迎区域 -->
        <div class="welcome-section">
            <div class="welcome-title">👋 欢迎回来，管理员！</div>
            <p>今天是 <%= new java.text.SimpleDateFormat("yyyy年MM月dd日 EEEE").format(new java.util.Date()) %></p>
        </div>
        
        <!-- 统计卡片 -->
        <div class="dashboard-cards">
            <div class="dashboard-card" onclick="location.href='${pageContext.request.contextPath}/book/query'">
                <div class="card-icon">📚</div>
                <div class="card-value">${totalBooks}</div>
                <div class="card-title">图书总数</div>
                <div class="card-subtitle">点击查看所有图书</div>
            </div>
            
            <div class="dashboard-card" onclick="location.href='${pageContext.request.contextPath}/admin/user/list'">
                <div class="card-icon">👥</div>
                <div class="card-value">${totalUsers}</div>
                <div class="card-title">用户总数</div>
                <div class="card-subtitle">管理员：${adminCount}，读者：${readerCount}</div>
            </div>
            
            <div class="dashboard-card" onclick="location.href='${pageContext.request.contextPath}/admin/borrow'">
                <div class="card-icon">📖</div>
                <div class="card-value">${todayBorrowCount}</div>
                <div class="card-title">今日借阅数</div>
                <div class="card-subtitle">今日借出图书数量</div>
            </div>
            
            <div class="dashboard-card" onclick="location.href='${pageContext.request.contextPath}/admin/return'">
                <div class="card-icon">⏰</div>
                <div class="card-value">${overdueCount}</div>
                <div class="card-title">逾期未还数</div>
                <div class="card-subtitle">需要处理的逾期图书</div>
            </div>
        </div>
        
        <!-- 快速操作 -->
        <h3 style="margin-top: 30px;">📋 快速操作</h3>
        <div class="quick-actions">
            <a href="${pageContext.request.contextPath}/jsp/admin/bookAdd.jsp" class="quick-action-btn">📥 图书入库</a>
            <a href="${pageContext.request.contextPath}/admin/borrow" class="quick-action-btn">📝 借书登记</a>
            <a href="${pageContext.request.contextPath}/admin/return" class="quick-action-btn">↪️ 还书处理</a>
            <a href="${pageContext.request.contextPath}/admin/user/list" class="quick-action-btn">👥 用户管理</a>
            <a href="${pageContext.request.contextPath}/admin/report/rank" class="quick-action-btn">📊 借阅排行榜</a>
        </div>
        
        <!-- 系统信息 -->
        <div style="margin-top: 30px; background: #fff; padding: 20px; border-radius: 10px;">
            <h3 style="margin-top: 0;">ℹ️ 系统信息</h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 15px;">
                <div>
                    <strong>系统版本：</strong>图书馆管理系统 v1.0.0
                </div>
                <div>
                    <strong>服务器时间：</strong><%= new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new java.util.Date()) %>
                </div>
                <div>
                    <strong>数据库：</strong>MySQL 8.0
                </div>
                <div>
                    <strong>运行环境：</strong>Tomcat 8.5 / Java 8
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // 页面加载完成后显示欢迎消息
        document.addEventListener('DOMContentLoaded', function() {
            console.log('管理员首页加载完成');
            
            // 添加点击效果
            var cards = document.querySelectorAll('.dashboard-card');
            cards.forEach(function(card) {
                card.addEventListener('click', function() {
                    this.style.transform = 'scale(0.98)';
                    setTimeout(() => {
                        this.style.transform = '';
                    }, 150);
                });
            });
        });
    </script>
</body>
</html>