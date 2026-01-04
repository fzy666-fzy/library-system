package com.servlet;

import com.bean.Book;
import com.dao.BookDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class ReaderBookQueryServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        try {
            // 获取读者查询条件
            String isbn = req.getParameter("isbn");
            String bookName = req.getParameter("bookName");
            String author = req.getParameter("author");
            String publisher = req.getParameter("publisher");
            String location = req.getParameter("location");
            
            System.out.println("【ReaderBookQueryServlet】查询条件：");
            System.out.println("  ISBN: " + isbn);
            System.out.println("  书名: " + bookName);
            System.out.println("  作者: " + author);
            System.out.println("  出版社: " + publisher);
            System.out.println("  位置: " + location);
            
            // 执行查询
            List<Book> bookList = bookDAO.queryBooks(isbn, bookName, author, publisher, location);
            System.out.println("【ReaderBookQueryServlet】查询到图书数量：" + (bookList != null ? bookList.size() : 0));
            
            req.setAttribute("bookList", bookList);
            
            // 转发到读者图书查询页面
            req.getRequestDispatcher("/jsp/reader/bookQuery.jsp").forward(req, resp);
            
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", "查询失败：" + e.getMessage());
            req.getRequestDispatcher("/jsp/reader/bookQuery.jsp").forward(req, resp);
        }
    }
}