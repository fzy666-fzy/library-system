package com.servlet;

import com.bean.User;
import com.dao.UserDAO;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class ReaderPwdServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }
        // 跳转修改密码页
        req.getRequestDispatcher("/jsp/reader/changePwd.jsp").forward(req, resp);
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
        String oldPwd = req.getParameter("oldPwd");
        String newPwd = req.getParameter("newPwd");
        String reNewPwd = req.getParameter("reNewPwd");

        // 校验原密码
        if (!BCrypt.checkpw(oldPwd, user.getPassword())) {
            req.setAttribute("msg", "原密码错误");
            doGet(req, resp);
            return;
        }
        // 校验新密码一致性
        if (!newPwd.equals(reNewPwd)) {
            req.setAttribute("msg", "两次新密码不一致");
            doGet(req, resp);
            return;
        }

        // 更新密码
        int result = userDAO.updatePassword(user.getId(), newPwd);
        if (result > 0) {
            // 密码修改成功，退出登录
            session.invalidate();
            req.setAttribute("msg", "密码修改成功，请重新登录");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("msg", "密码修改失败");
            doGet(req, resp);
        }
    }
}