package com.servlet;

import com.bean.Book;
import com.bean.BorrowRecord;
import com.bean.User;
import com.dao.BookDAO;
import com.dao.BorrowRecordDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class ReaderBorrowServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();
    private BorrowRecordDAO borrowDAO = new BorrowRecordDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String pathInfo = req.getPathInfo();
        
        if (pathInfo == null || "/selfBorrow".equals(pathInfo)) {
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp); // 自助借书页
        } else if ("/selfReturn".equals(pathInfo)) {
            queryReaderBorrowRecords(req, resp, "borrowed"); // 自助还书页
        } else if ("/record".equals(pathInfo)) {
            queryReaderBorrowRecords(req, resp, null); // 借阅记录
        } else {
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String pathInfo = req.getPathInfo();
        
        if ("/selfBorrow/confirm".equals(pathInfo)) {
            selfBorrow(req, resp); // 确认自助借书
        } else if ("/selfReturn/confirm".equals(pathInfo)) {
            selfReturn(req, resp); // 确认自助还书
        } else {
            doGet(req, resp);
        }
    }

    // 1. 读者自助借书
    private void selfBorrow(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String isbn = req.getParameter("isbn");
        
        if (isbn == null || isbn.isEmpty()) {
            req.setAttribute("errorMsg", "请输入ISBN");
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
            return;
        }

        // 查询图书
        Book book = bookDAO.getBookByIsbn(isbn);
        if (book == null) {
            req.setAttribute("errorMsg", "图书不存在");
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
            return;
        }
        
        if (book.getStock() <= 0) {
            req.setAttribute("errorMsg", "图书库存不足");
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
            return;
        }

        // 检查用户借阅数量
        int borrowCount = borrowDAO.getUserBorrowCount(user.getId());
        if (borrowCount >= 5) {
            req.setAttribute("errorMsg", "您已借满5本图书，无法继续借书");
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
            return;
        }
        
        // 检查是否已借阅该书
        if (borrowDAO.hasBorrowedBook(user.getId(), book.getId())) {
            req.setAttribute("errorMsg", "您已借阅该图书，请先归还");
            req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
            return;
        }

        // 执行借书操作
        int borrowResult = borrowDAO.addBorrowRecord(user.getId(), book.getId());
        int stockResult = 0;
        
        if (borrowResult > 0) {
            stockResult = bookDAO.reduceStock(book.getId());
        }
        
        if (borrowResult > 0 && stockResult > 0) {
            req.setAttribute("msg", "自助借书成功，借阅期限30天");
        } else {
            req.setAttribute("errorMsg", "借书失败，请重试");
        }
        
        req.getRequestDispatcher("/jsp/reader/selfBorrow.jsp").forward(req, resp);
    }

    // 2. 查询读者借阅记录
    private void queryReaderBorrowRecords(HttpServletRequest req, HttpServletResponse resp, String defaultStatus) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String status = req.getParameter("status");
        if (status == null && defaultStatus != null) {
            status = defaultStatus;
        }

        // 查询记录
        List<BorrowRecord> recordList = borrowDAO.getRecordsByUserId(user.getId(), status);
        req.setAttribute("recordList", recordList);
        req.setAttribute("status", status);

        // 根据路径转发到不同页面
        String pathInfo = req.getPathInfo();
        if (pathInfo != null && pathInfo.contains("selfReturn")) {
            req.getRequestDispatcher("/jsp/reader/selfReturn.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/jsp/reader/borrowRecord.jsp").forward(req, resp);
        }
    }

    // 3. 读者自助还书
    private void selfReturn(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        Integer recordId = null;
        try {
            recordId = Integer.parseInt(req.getParameter("recordId"));
        } catch (NumberFormatException e) {
            req.setAttribute("errorMsg", "记录ID格式错误");
            queryReaderBorrowRecords(req, resp, "borrowed");
            return;
        }

        // 查询记录
        BorrowRecord record = borrowDAO.getRecordById(recordId);
        if (record == null || !record.getUserId().equals(user.getId())) {
            req.setAttribute("errorMsg", "借阅记录不存在或不属于您");
            queryReaderBorrowRecords(req, resp, "borrowed");
            return;
        }

        // 计算逾期天数
        int overdueDays = borrowDAO.calculateOverdueDays(record.getDueDate());
        BigDecimal overdueFee = new BigDecimal(overdueDays).multiply(new BigDecimal("1.00"));

        // 执行还书操作
        int returnResult = borrowDAO.returnBook(recordId, overdueDays, overdueFee);
        int stockResult = 0;
        
        if (returnResult > 0) {
            stockResult = bookDAO.increaseStock(record.getBookId());
        }

        if (returnResult > 0 && stockResult > 0) {
            if (overdueDays > 0) {
                req.setAttribute("msg", "自助还书成功，逾期费用：" + overdueFee + "元");
            } else {
                req.setAttribute("msg", "自助还书成功");
            }
        } else {
            req.setAttribute("errorMsg", "还书失败，请重试");
        }
        
        queryReaderBorrowRecords(req, resp, "borrowed");
    }
}