package com.servlet;

import com.bean.User;
import com.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class ReaderInfoServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        // 查询最新个人信息（避免缓存）
        User latestUser = userDAO.getUserById(user.getId());
        req.setAttribute("user", latestUser);
        // 跳转个人信息页
        req.getRequestDispatcher("/jsp/reader/personalInfo.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        // 获取表单数据
        String realName = req.getParameter("realName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        // 更新信息
        user.setRealName(realName);
        user.setEmail(email);
        user.setPhone(phone);
        int result = userDAO.updateUserInfo(user);

        // 更新Session中的用户信息
        session.setAttribute("user", userDAO.getUserById(user.getId()));
        req.setAttribute("msg", result > 0 ? "信息修改成功" : "信息修改失败");
        doGet(req, resp);
    }
}