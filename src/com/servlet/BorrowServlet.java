package com.servlet;

import com.bean.Book;
import com.bean.User;
import com.dao.BookDAO;
import com.dao.BorrowRecordDAO;
import com.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class BorrowServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private BookDAO bookDAO = new BookDAO();
    private BorrowRecordDAO borrowDAO = new BorrowRecordDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        // 跳转借书登记页
        req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if ("queryUser".equals(action)) {
            queryUser(req, resp); // 查询读者信息
        } else if ("queryBook".equals(action)) {
            queryBook(req, resp); // 查询图书信息
        } else if ("confirmBorrow".equals(action)) {
            confirmBorrow(req, resp); // 确认借书
        } else {
            doGet(req, resp);
        }
    }

    // 1. 查询读者信息（按读者ID/用户名）
    private void queryUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userIdStr = req.getParameter("userId");
        if (userIdStr != null && !userIdStr.isEmpty()) {
            try {
                User user = userDAO.getUserById(Integer.parseInt(userIdStr));
                req.setAttribute("user", user);
                
                // 检查用户状态
                if (user != null) {
                    if ("disabled".equals(user.getStatus())) {
                        req.setAttribute("errorMsg", "用户已被禁用，无法借书");
                    } else {
                        // 检查用户当前借阅数量
                        int borrowCount = borrowDAO.getUserBorrowCount(user.getId());
                        if (borrowCount >= 5) { // 假设最多借5本
                            req.setAttribute("errorMsg", "用户已借满5本，无法继续借书");
                        }
                    }
                } else {
                    req.setAttribute("errorMsg", "用户不存在");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("errorMsg", "用户ID格式错误");
            }
        }
        req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
    }

    // 2. 查询图书信息（按ISBN/书名）
    private void queryBook(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String isbn = req.getParameter("isbn");
        if (isbn != null && !isbn.isEmpty()) {
            Book book = bookDAO.getBookByIsbn(isbn);
            req.setAttribute("book", book);
            
            if (book == null) {
                req.setAttribute("errorMsg", "图书不存在");
            } else if (book.getStock() <= 0) {
                req.setAttribute("errorMsg", "图书库存不足");
            }
        }
        req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
    }

    // 3. 确认借书（创建借阅记录+减少库存）
    private void confirmBorrow(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Integer userId = Integer.parseInt(req.getParameter("userId"));
            Integer bookId = Integer.parseInt(req.getParameter("bookId"));
            String isbn = req.getParameter("isbn");

            // 校验用户
            User user = userDAO.getUserById(userId);
            if (user == null) {
                req.setAttribute("errorMsg", "用户不存在");
                req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
                return;
            }
            
            if ("disabled".equals(user.getStatus())) {
                req.setAttribute("errorMsg", "用户已被禁用，无法借书");
                req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
                return;
            }
            
            // 检查用户借阅数量
            int borrowCount = borrowDAO.getUserBorrowCount(userId);
            if (borrowCount >= 5) {
                req.setAttribute("errorMsg", "用户已借满5本，无法继续借书");
                req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
                return;
            }

            // 校验图书
            Book book = bookDAO.getBookByIsbn(isbn);
            if (book == null) {
                req.setAttribute("errorMsg", "图书不存在");
                req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
                return;
            }
            
            if (book.getStock() <= 0) {
                req.setAttribute("errorMsg", "图书库存不足");
                req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
                return;
            }
            
            // 检查是否已借阅该书
            if (borrowDAO.hasBorrowedBook(userId, bookId)) {
                req.setAttribute("errorMsg", "用户已借阅该图书，请先归还");
                req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
                return;
            }

            // 执行借书操作
            int borrowResult = borrowDAO.addBorrowRecord(userId, bookId);
            int stockResult = 0;
            
            if (borrowResult > 0) {
                stockResult = bookDAO.reduceStock(bookId);
            }
            
            if (borrowResult > 0 && stockResult > 0) {
                req.setAttribute("msg", "借书成功（借阅期限30天）");
                req.setAttribute("user", user);
                req.setAttribute("book", book);
            } else {
                req.setAttribute("errorMsg", "借书失败，请重试");
            }
        } catch (NumberFormatException e) {
            req.setAttribute("errorMsg", "参数错误");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", "系统错误：" + e.getMessage());
        }
        
        req.getRequestDispatcher("/jsp/admin/borrow.jsp").forward(req, resp);
    }
}