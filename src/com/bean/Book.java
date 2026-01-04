package com.bean;

import java.util.Date;

public class Book {
    // 对应book表字段
    private Integer id;         // 图书ID（自增）
    private String isbn;        // ISBN（唯一）
    private String bookName;    // 书名
    private String author;      // 作者
    private String publisher;   // 出版社
    private Date publishDate;   // 出版日期
    private String location;    // 馆藏位置（A区/B区）
    private Integer stock;      // 库存数量
    private String coverUrl;    // 封面图片路径（可选）
    private Date createTime;    // 入库时间

    // 无参构造（必要）
    public Book() {}

    // 入库用构造（图书入库时使用）
    public Book(String isbn, String bookName, String author, String publisher, Date publishDate, String location, Integer stock) {
        this.isbn = isbn;
        this.bookName = bookName;
        this.author = author;
        this.publisher = publisher;
        this.publishDate = publishDate;
        this.location = location;
        this.stock = stock;
    }

    // 完整Getter&Setter（无遗漏）
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    public String getBookName() { return bookName; }
    public void setBookName(String bookName) { this.bookName = bookName; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public String getPublisher() { return publisher; }
    public void setPublisher(String publisher) { this.publisher = publisher; }
    public Date getPublishDate() { return publishDate; }
    public void setPublishDate(Date publishDate) { this.publishDate = publishDate; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public Integer getStock() { return stock; }
    public void setStock(Integer stock) { this.stock = stock; }
    public String getCoverUrl() { return coverUrl; }
    public void setCoverUrl(String coverUrl) { this.coverUrl = coverUrl; }
    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }
}