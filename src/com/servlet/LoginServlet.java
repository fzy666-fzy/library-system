package com.servlet;

import com.bean.User;
import com.dao.UserDAO;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        // 获取表单参数
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String role = req.getParameter("role");
        
        System.out.println("【LoginServlet】登录尝试 - 用户名: " + username + ", 角色: " + role);
        
        // 验证用户
        User user = userDAO.login(username, role);
        
        if (user != null) {
            System.out.println("【LoginServlet】用户存在: " + user.getUsername() + ", 角色: " + user.getRole());
            System.out.println("【LoginServlet】数据库密码: " + user.getPassword());
            
            // 检查密码
            boolean passwordCorrect = BCrypt.checkpw(password, user.getPassword());
            System.out.println("【LoginServlet】密码验证结果: " + passwordCorrect);
            
            if (passwordCorrect) {
                // 登录成功：存入Session，跳转对应角色首页
                HttpSession session = req.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userRole", user.getRole()); // 单独存储角色
                System.out.println("【LoginServlet】登录成功，用户角色: " + user.getRole());
                System.out.println("【LoginServlet】Session ID: " + session.getId());
                
                // 清除可能的错误消息
                session.removeAttribute("loginError");
                
                if ("admin".equals(user.getRole())) {
                    System.out.println("【LoginServlet】跳转到管理员首页: " + req.getContextPath() + "/jsp/admin/main.jsp");
                    resp.sendRedirect(req.getContextPath() + "/jsp/admin/main.jsp");
                } else {
                    System.out.println("【LoginServlet】跳转到读者中心: " + req.getContextPath() + "/reader/center");
                    resp.sendRedirect(req.getContextPath() + "/reader/center");
                }
            } else {
                // 密码错误
                System.out.println("【LoginServlet】密码错误");
                req.setAttribute("msg", "密码错误");
                req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
            }
        } else {
            // 用户不存在或角色不对
            System.out.println("【LoginServlet】用户不存在或角色不正确");
            req.setAttribute("msg", "用户名/角色错误或账户被禁用");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 检查是否有注销操作
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }
        
        // 直接访问登录页，转发到login.jsp
        req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
    }
}