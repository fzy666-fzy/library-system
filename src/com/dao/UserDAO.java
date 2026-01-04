package com.dao;

import com.bean.User;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO extends BaseDAO {
    
    // 1. 用户注册
    public int register(User user) {
        String sql = "INSERT INTO user(username, password, real_name, email, phone, role) VALUES(?, ?, ?, ?, ?, ?)";
        Object[] params = {
            user.getUsername(), 
            user.getPassword(),
            user.getRealName(),
            user.getEmail(),
            user.getPhone(),
            user.getRole()
        };
        return update(sql, params);
    }

    // 2. 用户登录
    public User login(String username, String role) {
        String sql = "SELECT * FROM user WHERE username = ? AND role = ? AND status = 'normal'";
        Object[] params = {username, role};
        return (User) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                    user.setRealName(rs.getString("real_name"));
                    user.setEmail(rs.getString("email"));
                    user.setPhone(rs.getString("phone"));
                    user.setRole(rs.getString("role"));
                    user.setStatus(rs.getString("status"));
                    user.setRegisterTime(rs.getTimestamp("register_time"));
                    return user;
                }
                return null;
            }
        });
    }

    // 3. 检查用户名是否已存在
    public boolean checkUsernameExist(String username) {
        String sql = "SELECT COUNT(*) FROM user WHERE username = ?";
        Object[] params = {username};
        Integer count = (Integer) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null && count > 0;
    }

    // 4. 检查邮箱是否已存在
    public boolean checkEmailExist(String email) {
        String sql = "SELECT COUNT(*) FROM user WHERE email = ?";
        Object[] params = {email};
        Integer count = (Integer) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null && count > 0;
    }

    // 5. 检查手机号是否已存在
    public boolean checkPhoneExist(String phone) {
        String sql = "SELECT COUNT(*) FROM user WHERE phone = ?";
        Object[] params = {phone};
        Integer count = (Integer) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null && count > 0;
    }

    // 6. 分页查询用户列表
    public List<User> queryUserList(String username, String role) {
        StringBuilder sql = new StringBuilder("SELECT * FROM user WHERE 1=1");
        List<Object> params = new ArrayList<>();
        
        if (username != null && !username.isEmpty()) {
            sql.append(" AND username LIKE ?");
            params.add("%" + username + "%");
        }
        if (role != null && !"全部".equals(role)) {
            sql.append(" AND role = ?");
            params.add(role);
        }
        
        return (List<User>) queryList(sql.toString(), params.toArray(), new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                List<User> list = new ArrayList<>();
                while (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setRealName(rs.getString("real_name"));
                    user.setEmail(rs.getString("email"));
                    user.setPhone(rs.getString("phone"));
                    user.setRole(rs.getString("role"));
                    user.setStatus(rs.getString("status"));
                    user.setRegisterTime(rs.getTimestamp("register_time"));
                    list.add(user);
                }
                return list;
            }
        });
    }

    // 7. 启用/禁用用户
    public int updateUserStatus(Integer userId, String status) {
        String sql = "UPDATE user SET status = ? WHERE id = ?";
        return update(sql, new Object[]{status, userId});
    }

    // 8. 重置密码
    public int resetPassword(Integer userId) {
        String encryptPwd = BCrypt.hashpw("123456", BCrypt.gensalt());
        String sql = "UPDATE user SET password = ? WHERE id = ?";
        return update(sql, new Object[]{encryptPwd, userId});
    }

    // 9. 根据ID查询用户
    public User getUserById(Integer userId) {
        String sql = "SELECT * FROM user WHERE id = ?";
        Object[] params = {userId};
        return (User) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                    user.setRealName(rs.getString("real_name"));
                    user.setEmail(rs.getString("email"));
                    user.setPhone(rs.getString("phone"));
                    user.setRole(rs.getString("role"));
                    user.setStatus(rs.getString("status"));
                    user.setRegisterTime(rs.getTimestamp("register_time"));
                    return user;
                }
                return null;
            }
        });
    }

    // 10. 更新用户个人信息
    public int updateUserInfo(User user) {
        String sql = "UPDATE user SET real_name = ?, email = ?, phone = ? WHERE id = ?";
        Object[] params = {
            user.getRealName(),
            user.getEmail(),
            user.getPhone(),
            user.getId()
        };
        return update(sql, params);
    }

    // 11. 修改密码
    public int updatePassword(Integer userId, String newPwd) {
        String encryptPwd = BCrypt.hashpw(newPwd, BCrypt.gensalt());
        String sql = "UPDATE user SET password = ? WHERE id = ?";
        return update(sql, new Object[]{encryptPwd, userId});
    }

    // 12. 获取用户总数 - 新增方法
    public int getTotalUsersCount() {
        String sql = "SELECT COUNT(*) FROM user";
        Integer count = (Integer) queryOne(sql, null, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null ? count : 0;
    }

    // 13. 按角色统计用户数量 - 新增方法
    public int getUsersCountByRole(String role) {
        String sql = "SELECT COUNT(*) FROM user WHERE role = ?";
        Object[] params = {role};
        Integer count = (Integer) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null ? count : 0;
    }
}