package com.bean;

import java.util.Date;

public class User {
    // 对应user表字段
    private Integer id;         // 用户ID（自增）
    private String username;    // 用户名（唯一）
    private String password;    // 加密密码（bcrypt）
    private String realName;    // 真实姓名
    private String email;       // 邮箱（唯一）
    private String phone;       // 手机号（唯一）
    private String role;        // 角色（admin/reader）
    private String status;      // 状态（normal/disabled）
    private Date registerTime;  // 注册时间

    // 无参构造（必要）
    public User() {}

    // 注册用构造（读者注册时使用）
    public User(String username, String password, String realName, String email, String phone, String role) {
        this.username = username;
        this.password = password;
        this.realName = realName;
        this.email = email;
        this.phone = phone;
        this.role = role;
    }

    // 完整Getter&Setter（无遗漏）
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getRealName() { return realName; }
    public void setRealName(String realName) { this.realName = realName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Date getRegisterTime() { return registerTime; }
    public void setRegisterTime(Date registerTime) { this.registerTime = registerTime; }
}