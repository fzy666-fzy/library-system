package com.servlet;

import com.bean.Book;
import com.dao.BookDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

public class BookServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        // 验证用户权限
        HttpSession session = req.getSession();
        com.bean.User user = (com.bean.User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String pathInfo = req.getPathInfo();
        System.out.println("【BookServlet】doGet请求: " + pathInfo + ", 用户角色: " + user.getRole());
        
        if (pathInfo == null || "/query".equals(pathInfo)) {
            queryBooks(req, resp); // 图书查询
        } else if ("/edit".equals(pathInfo)) {
            toEditPage(req, resp); // 转到编辑页面
        } else if ("/delete".equals(pathInfo)) {
            deleteBook(req, resp); // 删除图书
        } else if ("/add".equals(pathInfo)) {
            // 转到添加页面
            req.getRequestDispatcher("/jsp/admin/bookAdd.jsp").forward(req, resp);
        } else {
            queryBooks(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        // 验证用户权限
        HttpSession session = req.getSession();
        com.bean.User user = (com.bean.User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String pathInfo = req.getPathInfo();
        System.out.println("【BookServlet】doPost请求: " + pathInfo + ", 用户角色: " + user.getRole());
        
        if ("/add".equals(pathInfo)) {
            addBook(req, resp); // 图书入库
        } else if ("/edit".equals(pathInfo)) {
            updateBook(req, resp); // 更新图书
        } else {
            doGet(req, resp);
        }
    }

    // 1. 图书入库
    private void addBook(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取表单数据
        String isbn = req.getParameter("isbn");
        String bookName = req.getParameter("bookName");
        String author = req.getParameter("author");
        String publisher = req.getParameter("publisher");
        Date publishDate = null;
        try {
            String publishDateStr = req.getParameter("publishDate");
            if (publishDateStr != null && !publishDateStr.isEmpty()) {
                publishDate = sdf.parse(publishDateStr);
            }
        } catch (ParseException e) {
            e.printStackTrace();
        }
        String location = req.getParameter("location");
        Integer stock = Integer.parseInt(req.getParameter("stock"));
        String coverUrl = req.getParameter("coverUrl");

        // 验证ISBN是否已存在
        Book existingBook = bookDAO.getBookByIsbn(isbn);
        if (existingBook != null) {
            req.setAttribute("msg", "入库失败：ISBN已存在");
            req.getRequestDispatcher("/jsp/admin/bookAdd.jsp").forward(req, resp);
            return;
        }

        // 入库操作
        Book book = new Book(isbn, bookName, author, publisher, publishDate, location, stock);
        book.setCoverUrl(coverUrl);
        int result = bookDAO.addBook(book);
        
        if (result > 0) {
            req.setAttribute("msg", "入库成功");
        } else {
            req.setAttribute("msg", "入库失败");
        }
        req.getRequestDispatcher("/jsp/admin/bookAdd.jsp").forward(req, resp);
    }

    // 2. 条件查询图书（多条件）
    private void queryBooks(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取查询条件
        String isbn = req.getParameter("isbn");
        String bookName = req.getParameter("bookName");
        String author = req.getParameter("author");
        String publisher = req.getParameter("publisher");
        String location = req.getParameter("location");

        // 执行查询
        List<Book> bookList = bookDAO.queryBooks(isbn, bookName, author, publisher, location);
        req.setAttribute("bookList", bookList);
        req.setAttribute("queryParams", req.getParameterMap()); // 回显查询条件
        
        // 根据用户角色转到不同的页面
        HttpSession session = req.getSession();
        com.bean.User user = (com.bean.User) session.getAttribute("user");
        
        if (user != null && "admin".equals(user.getRole())) {
            req.getRequestDispatcher("/jsp/admin/bookQuery.jsp").forward(req, resp);
        } else {
            // 读者访问图书查询，转到读者查询页面
            req.getRequestDispatcher("/jsp/reader/bookQuery.jsp").forward(req, resp);
        }
    }

    // 3. 转到编辑页面（回显图书数据）
    private void toEditPage(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer bookId = Integer.parseInt(req.getParameter("bookId"));
        Book book = bookDAO.getBookById(bookId);
        
        if (book == null) {
            resp.sendRedirect(req.getContextPath() + "/book/query?msg=图书不存在");
            return;
        }
        
        req.setAttribute("book", book);
        req.getRequestDispatcher("/jsp/admin/bookEdit.jsp").forward(req, resp);
    }

    // 4. 更新图书信息
    private void updateBook(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取表单数据
        Integer bookId = Integer.parseInt(req.getParameter("bookId"));
        String isbn = req.getParameter("isbn");
        String bookName = req.getParameter("bookName");
        String author = req.getParameter("author");
        String publisher = req.getParameter("publisher");
        Date publishDate = null;
        try {
            String publishDateStr = req.getParameter("publishDate");
            if (publishDateStr != null && !publishDateStr.isEmpty()) {
                publishDate = sdf.parse(publishDateStr);
            }
        } catch (ParseException e) {
            e.printStackTrace();
        }
        String location = req.getParameter("location");
        Integer stock = Integer.parseInt(req.getParameter("stock"));
        String coverUrl = req.getParameter("coverUrl");

        // 验证ISBN是否已存在（排除自身）
        if (bookDAO.checkIsbnExist(isbn, bookId)) {
            req.setAttribute("msg", "更新失败：ISBN已存在");
            Book book = bookDAO.getBookById(bookId);
            req.setAttribute("book", book);
            req.getRequestDispatcher("/jsp/admin/bookEdit.jsp").forward(req, resp);
            return;
        }

        // 执行更新
        Book book = new Book(isbn, bookName, author, publisher, publishDate, location, stock);
        book.setId(bookId);
        book.setCoverUrl(coverUrl);
        
        int result = bookDAO.updateBook(book);
        if (result > 0) {
            req.setAttribute("msg", "更新成功");
        } else {
            req.setAttribute("msg", "更新失败");
        }
        
        // 回显数据并转到编辑页面
        req.setAttribute("book", book);
        req.getRequestDispatcher("/jsp/admin/bookEdit.jsp").forward(req, resp);
    }

    // 5. 删除图书
    private void deleteBook(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer bookId = Integer.parseInt(req.getParameter("bookId"));
        int result = bookDAO.deleteBook(bookId);
        
        if (result > 0) {
            resp.sendRedirect(req.getContextPath() + "/book/query?msg=删除成功");
        } else {
            resp.sendRedirect(req.getContextPath() + "/book/query?msg=删除失败");
        }
    }
}