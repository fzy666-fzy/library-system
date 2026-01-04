package com.servlet;

import com.dao.BorrowRecordDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class ReportServlet extends HttpServlet {
    private BorrowRecordDAO borrowDAO = new BorrowRecordDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        // 获取时间类型（按月/按季度）
        String timeType = req.getParameter("timeType") == null ? "month" : req.getParameter("timeType");
        // 查询排行榜数据
        List<Object[]> bookRank = borrowDAO.getBookBorrowRank(timeType); // 图书排行榜
        List<Object[]> userRank = borrowDAO.getUserBorrowRank(timeType); // 用户排行榜

        // 存入请求域
        req.setAttribute("bookRank", bookRank);
        req.setAttribute("userRank", userRank);
        req.setAttribute("timeType", timeType);
        // 跳转排行榜页面
        req.getRequestDispatcher("/jsp/admin/borrowRank.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 生成报表：获取时间类型，重定向到doGet
        String timeType = req.getParameter("timeType");
        resp.sendRedirect(req.getContextPath() + "/admin/report/rank?timeType=" + timeType);
    }
}