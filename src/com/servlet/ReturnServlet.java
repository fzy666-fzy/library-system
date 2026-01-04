package com.servlet;

import com.bean.BorrowRecord;
import com.dao.BookDAO;
import com.dao.BorrowRecordDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;

public class ReturnServlet extends HttpServlet {
    private BorrowRecordDAO borrowDAO = new BorrowRecordDAO();
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String recordIdStr = req.getParameter("recordId");
        
        if (recordIdStr != null && !recordIdStr.isEmpty()) {
            try {
                Integer recordId = Integer.parseInt(recordIdStr);
                BorrowRecord record = borrowDAO.getRecordById(recordId);
                
                if (record != null) {
                    // 计算逾期费用（1元/天）
                    int overdueDays = borrowDAO.calculateOverdueDays(record.getDueDate());
                    BigDecimal overdueFee = new BigDecimal(overdueDays).multiply(new BigDecimal("1.00"));
                    
                    req.setAttribute("record", record);
                    req.setAttribute("overdueDays", overdueDays);
                    req.setAttribute("overdueFee", overdueFee);
                } else {
                    req.setAttribute("msg", "未找到有效的借阅记录或该记录已归还");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("msg", "记录ID格式错误");
            }
        }
        req.getRequestDispatcher("/jsp/admin/returnBook.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        try {
            Integer recordId = Integer.parseInt(req.getParameter("recordId"));
            Integer overdueDays = Integer.parseInt(req.getParameter("overdueDays"));
            BigDecimal overdueFee = new BigDecimal(req.getParameter("overdueFee"));

            // 1. 获取借阅记录
            BorrowRecord record = borrowDAO.getRecordById(recordId);
            if (record == null) {
                req.setAttribute("msg", "借阅记录不存在");
                doGet(req, resp);
                return;
            }

            // 2. 更新借阅记录状态
            int updateResult = borrowDAO.returnBook(recordId, overdueDays, overdueFee);
            
            // 3. 增加图书库存
            int stockResult = 0;
            if (updateResult > 0) {
                stockResult = bookDAO.increaseStock(record.getBookId());
            }

            if (updateResult > 0 && stockResult > 0) {
                if (overdueDays > 0) {
                    req.setAttribute("msg", "还书成功，逾期费用：" + overdueFee + "元");
                } else {
                    req.setAttribute("msg", "还书成功");
                }
            } else {
                req.setAttribute("msg", "还书失败");
            }
            
            // 清空记录，避免重复提交
            req.setAttribute("record", null);
            req.setAttribute("overdueDays", 0);
            req.setAttribute("overdueFee", BigDecimal.ZERO);
            
        } catch (NumberFormatException e) {
            req.setAttribute("msg", "参数格式错误");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "系统错误：" + e.getMessage());
        }
        
        doGet(req, resp);
    }
}