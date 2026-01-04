package com.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.DriverManager;

public class DBUtil {
    // 数据库连接配置
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String DB_URL = "jdbc:mysql://localhost:3306/library_management?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true&characterEncoding=utf8";
    private static final String DB_USERNAME = "root";
    private static final String DB_PASSWORD = "123456";

    // 静态代码块：加载驱动
    static {
        try {
            Class.forName(DRIVER);
            System.out.println("【DBUtil】MySQL驱动加载成功！");
            
            // 测试数据库连接
            testConnection();
            
        } catch (ClassNotFoundException e) {
            System.err.println("【DBUtil】MySQL驱动加载失败！");
            throw new RuntimeException("数据库驱动加载失败", e);
        } catch (Exception e) {
            System.err.println("【DBUtil】数据库连接测试失败！");
            System.err.println("请确保：");
            System.err.println("1. MySQL服务已启动");
            System.err.println("2. 数据库library_management已创建");
            System.err.println("3. 数据库用户root密码123456正确");
            throw new RuntimeException("数据库连接测试失败", e);
        }
    }

    /**
     * 测试数据库连接
     */
    private static void testConnection() {
        Connection conn = null;
        try {
            conn = getConnection();
            if (conn != null && !conn.isClosed()) {
                System.out.println("【DBUtil】数据库连接成功！");
                
                // 检查表是否存在
                checkTables(conn);
            }
        } catch (Exception e) {
            throw new RuntimeException("数据库连接测试失败：" + e.getMessage(), e);
        } finally {
            closeResource(null, null, conn);
        }
    }

    /**
     * 检查必要的表是否存在
     */
    private static void checkTables(Connection conn) {
        String[] tables = {"user", "book", "borrow_record"};
        
        for (String table : tables) {
            try {
                String sql = "SHOW TABLES LIKE ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, table);
                ResultSet rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    System.out.println("【DBUtil】表 " + table + " 存在");
                } else {
                    System.err.println("【DBUtil】警告：表 " + table + " 不存在！");
                    System.err.println("请先执行 library_management.sql 创建数据库和表结构");
                }
                
                closeResource(rs, pstmt, null);
            } catch (SQLException e) {
                System.err.println("【DBUtil】检查表 " + table + " 失败：" + e.getMessage());
            }
        }
    }

    /**
     * 获取数据库连接
     */
    public static Connection getConnection() {
        try {
            Connection conn = DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
            return conn;
        } catch (SQLException e) {
            System.err.println("【DBUtil】获取数据库连接失败！");
            System.err.println("URL: " + DB_URL);
            System.err.println("用户名: " + DB_USERNAME);
            System.err.println("错误信息: " + e.getMessage());
            throw new RuntimeException("获取数据库连接失败", e);
        }
    }

    /**
     * 关闭数据库资源
     */
    public static void closeResource(ResultSet rs, PreparedStatement pstmt, Connection conn) {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * 重载：关闭资源（无需关闭ResultSet时使用）
     */
    public static void closeResource(PreparedStatement pstmt, Connection conn) {
        closeResource(null, pstmt, conn);
    }
}