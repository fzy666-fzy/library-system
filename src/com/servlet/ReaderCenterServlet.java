package com.servlet;

import com.bean.BorrowRecord;
import com.bean.User;
import com.dao.BorrowRecordDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class ReaderCenterServlet extends HttpServlet {
    private BorrowRecordDAO borrowDAO = new BorrowRecordDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        // 检查用户是否登录
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            // 获取用户未归还的借阅记录
            List<BorrowRecord> unreturnedRecords = borrowDAO.getRecordsByUserId(user.getId(), "borrowed");
            req.setAttribute("unreturnedCount", unreturnedRecords.size());
            
            if (!unreturnedRecords.isEmpty()) {
                req.setAttribute("latestRecord", unreturnedRecords.get(0)); // 最新的借阅记录
            }
            
            // 转发到读者中心页面
            req.getRequestDispatcher("/jsp/reader/center.jsp").forward(req, resp);
            
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", "获取个人信息失败：" + e.getMessage());
            req.getRequestDispatcher("/jsp/reader/center.jsp").forward(req, resp);
        }
    }
}