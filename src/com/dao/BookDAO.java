package com.dao;

import com.bean.Book;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BookDAO extends BaseDAO {
    
    // 1. 图书入库
    public int addBook(Book book) {
        String sql = "INSERT INTO book(isbn, book_name, author, publisher, publish_date, location, stock, cover_url) VALUES(?, ?, ?, ?, ?, ?, ?, ?)";
        Object[] params = {
            book.getIsbn(),
            book.getBookName(),
            book.getAuthor(),
            book.getPublisher(),
            book.getPublishDate(),
            book.getLocation(),
            book.getStock(),
            book.getCoverUrl()
        };
        return update(sql, params);
    }

    // 2. 多条件查询图书
    public List<Book> queryBooks(String isbn, String bookName, String author, String publisher, String location) {
        StringBuilder sql = new StringBuilder("SELECT * FROM book WHERE 1=1");
        List<Object> params = new ArrayList<>();
        
        if (isbn != null && !isbn.isEmpty()) {
            sql.append(" AND isbn LIKE ?");
            params.add("%" + isbn + "%");
        }
        if (bookName != null && !bookName.isEmpty()) {
            sql.append(" AND book_name LIKE ?");
            params.add("%" + bookName + "%");
        }
        if (author != null && !author.isEmpty()) {
            sql.append(" AND author LIKE ?");
            params.add("%" + author + "%");
        }
        if (publisher != null && !publisher.isEmpty()) {
            sql.append(" AND publisher LIKE ?");
            params.add("%" + publisher + "%");
        }
        if (location != null && !location.isEmpty() && !"全部".equals(location)) {
            sql.append(" AND location = ?");
            params.add(location);
        }
        
        sql.append(" ORDER BY create_time DESC");
        
        return (List<Book>) queryList(sql.toString(), params.toArray(), new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                List<Book> list = new ArrayList<>();
                while (rs.next()) {
                    Book book = new Book();
                    book.setId(rs.getInt("id"));
                    book.setIsbn(rs.getString("isbn"));
                    book.setBookName(rs.getString("book_name"));
                    book.setAuthor(rs.getString("author"));
                    book.setPublisher(rs.getString("publisher"));
                    book.setPublishDate(rs.getDate("publish_date"));
                    book.setLocation(rs.getString("location"));
                    book.setStock(rs.getInt("stock"));
                    book.setCoverUrl(rs.getString("cover_url"));
                    book.setCreateTime(rs.getTimestamp("create_time"));
                    list.add(book);
                }
                return list;
            }
        });
    }

    // 3. 根据ID查询图书
    public Book getBookById(Integer bookId) {
        String sql = "SELECT * FROM book WHERE id = ?";
        Object[] params = {bookId};
        return (Book) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    Book book = new Book();
                    book.setId(rs.getInt("id"));
                    book.setIsbn(rs.getString("isbn"));
                    book.setBookName(rs.getString("book_name"));
                    book.setAuthor(rs.getString("author"));
                    book.setPublisher(rs.getString("publisher"));
                    book.setPublishDate(rs.getDate("publish_date"));
                    book.setLocation(rs.getString("location"));
                    book.setStock(rs.getInt("stock"));
                    book.setCoverUrl(rs.getString("cover_url"));
                    book.setCreateTime(rs.getTimestamp("create_time"));
                    return book;
                }
                return null;
            }
        });
    }

    // 4. 根据ISBN查询图书
    public Book getBookByIsbn(String isbn) {
        String sql = "SELECT * FROM book WHERE isbn = ?";
        Object[] params = {isbn};
        return (Book) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    Book book = new Book();
                    book.setId(rs.getInt("id"));
                    book.setIsbn(rs.getString("isbn"));
                    book.setBookName(rs.getString("book_name"));
                    book.setAuthor(rs.getString("author"));
                    book.setPublisher(rs.getString("publisher"));
                    book.setPublishDate(rs.getDate("publish_date"));
                    book.setLocation(rs.getString("location"));
                    book.setStock(rs.getInt("stock"));
                    book.setCoverUrl(rs.getString("cover_url"));
                    book.setCreateTime(rs.getTimestamp("create_time"));
                    return book;
                }
                return null;
            }
        });
    }

    // 5. 更新图书信息
    public int updateBook(Book book) {
        String sql = "UPDATE book SET isbn = ?, book_name = ?, author = ?, publisher = ?, publish_date = ?, location = ?, stock = ?, cover_url = ? WHERE id = ?";
        Object[] params = {
            book.getIsbn(),
            book.getBookName(),
            book.getAuthor(),
            book.getPublisher(),
            book.getPublishDate(),
            book.getLocation(),
            book.getStock(),
            book.getCoverUrl(),
            book.getId()
        };
        return update(sql, params);
    }

    // 6. 删除图书
    public int deleteBook(Integer bookId) {
        String sql = "DELETE FROM book WHERE id = ?";
        return update(sql, new Object[]{bookId});
    }

    // 7. 减少库存
    public int reduceStock(Integer bookId) {
        String sql = "UPDATE book SET stock = stock - 1 WHERE id = ? AND stock > 0";
        return update(sql, new Object[]{bookId});
    }

    // 8. 增加库存
    public int increaseStock(Integer bookId) {
        String sql = "UPDATE book SET stock = stock + 1 WHERE id = ?";
        return update(sql, new Object[]{bookId});
    }

    // 9. 检查ISBN是否已存在（编辑时排除自身）
    public boolean checkIsbnExist(String isbn, Integer excludeId) {
        String sql = "SELECT COUNT(*) FROM book WHERE isbn = ? AND id != ?";
        Object[] params = {isbn, excludeId};
        Integer count = (Integer) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null && count > 0;
    }

    // 10. 获取图书总数 - 新增方法
    public int getTotalBooksCount() {
        String sql = "SELECT COUNT(*) FROM book";
        Integer count = (Integer) queryOne(sql, null, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return 0;
            }
        });
        return count != null ? count : 0;
    }
}