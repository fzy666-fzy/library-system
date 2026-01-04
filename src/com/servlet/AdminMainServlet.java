package com.servlet;

import com.bean.User;
import com.dao.BookDAO;
import com.dao.BorrowRecordDAO;
import com.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AdminMainServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();
    private UserDAO userDAO = new UserDAO();
    private BorrowRecordDAO borrowRecordDAO = new BorrowRecordDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        // 检查用户是否登录
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        // 检查用户是否为管理员
        if (!"admin".equals(user.getRole())) {
            // 如果不是管理员，重定向到读者中心
            resp.sendRedirect(req.getContextPath() + "/reader/center");
            return;
        }

        try {
            // 获取统计数据
            int totalBooks = bookDAO.getTotalBooksCount();
            int totalUsers = userDAO.getTotalUsersCount();
            int adminCount = userDAO.getUsersCountByRole("admin");
            int readerCount = userDAO.getUsersCountByRole("reader");
            int todayBorrowCount = borrowRecordDAO.getTodayBorrowCount();
            int overdueCount = borrowRecordDAO.getOverdueCount();
            
            // 设置请求属性
            req.setAttribute("totalBooks", totalBooks);
            req.setAttribute("totalUsers", totalUsers);
            req.setAttribute("adminCount", adminCount);
            req.setAttribute("readerCount", readerCount);
            req.setAttribute("todayBorrowCount", todayBorrowCount);
            req.setAttribute("overdueCount", overdueCount);
            
            // 转发到管理员主页
            req.getRequestDispatcher("/jsp/admin/main.jsp").forward(req, resp);
            
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", "获取统计数据失败：" + e.getMessage());
            req.getRequestDispatcher("/jsp/admin/main.jsp").forward(req, resp);
        }
    }
}