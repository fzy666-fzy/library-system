package com.servlet;

import com.bean.User;
import com.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class UserManageServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String pathInfo = req.getPathInfo();
        if ("/list".equals(pathInfo)) {
            queryUserList(req, resp); // 查询用户列表
        } else {
            queryUserList(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        Integer userId = Integer.parseInt(req.getParameter("userId"));
        String msg = "";

        // 执行对应操作：禁用/启用/重置密码
        switch (action) {
            case "disable":
                userDAO.updateUserStatus(userId, "disabled");
                msg = "禁用成功";
                break;
            case "enable":
                userDAO.updateUserStatus(userId, "normal");
                msg = "启用成功";
                break;
            case "resetPwd":
                userDAO.resetPassword(userId);
                msg = "密码已重置为123456";
                break;
        }

        // 操作后刷新列表
        resp.sendRedirect(req.getContextPath() + "/admin/user/list?msg=" + msg);
    }

    // 多条件查询用户列表
    private void queryUserList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String role = req.getParameter("role") == null ? "全部" : req.getParameter("role");
        List<User> userList = userDAO.queryUserList(username, role);
        req.setAttribute("userList", userList);
        req.setAttribute("queryParams", req.getParameterMap()); // 回显查询条件
        req.getRequestDispatcher("/jsp/admin/userManage.jsp").forward(req, resp);
    }
}