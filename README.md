# 图书管理系统

## 项目简介
这是一个基于Java Web的图书管理系统，使用Servlet + JSP + MySQL技术栈，实现了图书管理、用户管理、借阅管理、统计报表等核心功能。

## 功能特性
- 📚 图书管理：入库、查询、修改、删除
- 👥 用户管理：注册、登录、权限控制（管理员/读者）
- 🔄 借阅管理：借书、还书、续借、逾期计算
- 📊 统计报表：借阅排行、系统统计、可视化图表
- 🔒 安全机制：BCrypt密码加密、SQL注入防护、权限验证

## 运行环境
### 软件要求
- **JDK**: 1.8+
- **Tomcat**: 8.0/8.5
- **MySQL**: 8.0+
- **Eclipse**: 2022+（开发工具）
- **Navicat**: 16+（数据库管理工具，可选）

### 硬件要求
- 内存: 2GB+
- 硬盘: 1GB可用空间

## 快速开始

### 1. 数据库配置
```sql
-- 创建数据库
CREATE DATABASE library_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 导入初始化数据
-- 使用Navicat运行 sql/library_init.sql 文件