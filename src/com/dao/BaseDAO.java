package com.dao;

import com.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * 基础DAO类（完整修复版）
 */
public class BaseDAO {
    
    // 添加ResultSetHandler接口
    public interface ResultSetHandler {
        Object handle(ResultSet rs) throws SQLException;
    }

    /**
     * 通用更新操作
     */
    public int update(String sql, Object... params) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            if (params != null && params.length > 0) {
                for (int i = 0; i < params.length; i++) {
                    pstmt.setObject(i + 1, params[i]);
                }
            }
            return pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("数据库通用更新操作失败", e);
        } finally {
            DBUtil.closeResource(pstmt, conn);
        }
    }

    /**
     * 查询单条记录
     */
    public Object queryOne(String sql, Object[] params, ResultSetHandler handler) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            if (params != null && params.length > 0) {
                for (int i = 0; i < params.length; i++) {
                    pstmt.setObject(i + 1, params[i]);
                }
            }
            rs = pstmt.executeQuery();
            return handler.handle(rs);
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("数据库查询单条记录失败", e);
        } finally {
            DBUtil.closeResource(rs, pstmt, conn);
        }
    }

    /**
     * 查询多条记录
     */
    public List<?> queryList(String sql, Object[] params, ResultSetHandler handler) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            if (params != null && params.length > 0) {
                for (int i = 0; i < params.length; i++) {
                    pstmt.setObject(i + 1, params[i]);
                }
            }
            rs = pstmt.executeQuery();
            return (List<?>) handler.handle(rs);
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("数据库查询多条记录失败", e);
        } finally {
            DBUtil.closeResource(rs, pstmt, conn);
        }
    }
}