package com.servlet;

import com.bean.User;
import com.dao.UserDAO;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        // 获取表单参数
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String repassword = req.getParameter("repassword");
        String realName = req.getParameter("realName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        // 验证密码一致性
        if (!password.equals(repassword)) {
            req.setAttribute("msg", "两次密码不一致");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
            return;
        }

        // 检查用户名是否已存在
        if (userDAO.checkUsernameExist(username)) {
            req.setAttribute("msg", "用户名已存在");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
            return;
        }

        // 检查邮箱是否已存在
        if (userDAO.checkEmailExist(email)) {
            req.setAttribute("msg", "邮箱已存在");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
            return;
        }

        // 检查手机号是否已存在
        if (userDAO.checkPhoneExist(phone)) {
            req.setAttribute("msg", "手机号已存在");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
            return;
        }

        // 密码加密（bcrypt）
        String encryptPwd = BCrypt.hashpw(password, BCrypt.gensalt());
        
        // 创建用户对象（角色固定为reader）
        User user = new User(username, encryptPwd, realName, email, phone, "reader");
        
        // 注册入库
        int result = userDAO.register(user);
        if (result > 0) {
            resp.sendRedirect(req.getContextPath() + "/login?msg=注册成功，请登录");
        } else {
            req.setAttribute("msg", "注册失败，请重试");
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 直接访问注册页，转发到register.jsp
        req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
    }
}