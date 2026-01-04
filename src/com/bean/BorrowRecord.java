package com.bean;

import java.math.BigDecimal;
import java.util.Date;

public class BorrowRecord {
    // 对应borrow_record表字段
    private Integer id;         // 记录ID（自增）
    private Integer userId;     // 借阅用户ID（关联user表）
    private Integer bookId;     // 图书ID（关联book表）
    private Date borrowDate;    // 借出日期
    private Date dueDate;       // 应还日期（默认30天）
    private Date returnDate;    // 实际还书日期
    private Integer overdueDays;// 逾期天数
    private BigDecimal overdueFee; // 逾期费用
    private String status;      // 状态（borrowed/returned/overdue）

    // 扩展字段（查询时关联图书/用户信息用，非表字段）
    private String bookName;    // 图书名称（关联book表）
    private String isbn;        // 图书ISBN（关联book表）
    private String username;    // 用户名（关联user表）

    // 无参构造（必要）
    public BorrowRecord() {}

    // 借书用构造（创建借阅记录时使用）
    public BorrowRecord(Integer userId, Integer bookId, Date dueDate) {
        this.userId = userId;
        this.bookId = bookId;
        this.borrowDate = new Date(); // 默认为当前时间
        this.dueDate = dueDate;
        this.status = "borrowed"; // 初始状态：已借出
    }

    // 完整Getter&Setter（含扩展字段）
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }
    public Integer getBookId() { return bookId; }
    public void setBookId(Integer bookId) { this.bookId = bookId; }
    public Date getBorrowDate() { return borrowDate; }
    public void setBorrowDate(Date borrowDate) { this.borrowDate = borrowDate; }
    public Date getDueDate() { return dueDate; }
    public void setDueDate(Date dueDate) { this.dueDate = dueDate; }
    public Date getReturnDate() { return returnDate; }
    public void setReturnDate(Date returnDate) { this.returnDate = returnDate; }
    public Integer getOverdueDays() { return overdueDays; }
    public void setOverdueDays(Integer overdueDays) { this.overdueDays = overdueDays; }
    public BigDecimal getOverdueFee() { return overdueFee; }
    public void setOverdueFee(BigDecimal overdueFee) { this.overdueFee = overdueFee; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getBookName() { return bookName; }
    public void setBookName(String bookName) { this.bookName = bookName; }
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
}