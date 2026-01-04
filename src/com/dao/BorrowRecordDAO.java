package com.dao;

import com.bean.BorrowRecord;
import java.math.BigDecimal;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

public class BorrowRecordDAO extends BaseDAO {
    
    // 1. 添加借阅记录（默认30天借期）
    public int addBorrowRecord(Integer userId, Integer bookId) {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DAY_OF_MONTH, 30); // 应还日期=当前+30天
        Date dueDate = cal.getTime();
        
        String sql = "INSERT INTO borrow_record(user_id, book_id, borrow_date, due_date, status) VALUES(?, ?, ?, ?, ?)";
        Object[] params = {
            userId,
            bookId,
            new Date(), // 借出日期=当前时间
            dueDate,
            "borrowed"
        };
        return update(sql, params);
    }

    // 2. 还书（更新借阅记录）
    public int returnBook(Integer recordId, Integer overdueDays, BigDecimal overdueFee) {
        String sql = "UPDATE borrow_record SET return_date = ?, overdue_days = ?, overdue_fee = ?, status = ? WHERE id = ?";
        Object[] params = {
            new Date(), // 还书日期=当前时间
            overdueDays,
            overdueFee,
            "returned",
            recordId
        };
        return update(sql, params);
    }

    // 3. 计算逾期天数
    public int calculateOverdueDays(Date dueDate) {
        Date today = new Date();
        if (today.before(dueDate)) return 0;
        long diff = today.getTime() - dueDate.getTime();
        return (int) (diff / (1000 * 60 * 60 * 24));
    }

    // 4. 根据ID查询借阅记录
    public BorrowRecord getRecordById(Integer recordId) {
        String sql = "SELECT * FROM borrow_record WHERE id = ? AND status = 'borrowed'";
        Object[] params = {recordId};
        return (BorrowRecord) queryOne(sql, params, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                if (rs.next()) {
                    BorrowRecord record = new BorrowRecord();
                    record.setId(rs.getInt("id"));
                    record.setUserId(rs.getInt("user_id"));
                    record.setBookId(rs.getInt("book_id"));
                    record.setBorrowDate(rs.getTimestamp("borrow_date"));
                    record.setDueDate(rs.getTimestamp("due_date"));
                    record.setReturnDate(rs.getTimestamp("return_date"));
                    record.setOverdueDays(rs.getInt("overdue_days"));
                    record.setOverdueFee(rs.getBigDecimal("overdue_fee"));
                    record.setStatus(rs.getString("status"));
                    return record;
                }
                return null;
            }
        });
    }

    // 5. 根据用户ID查询借阅记录
    public List<BorrowRecord> getRecordsByUserId(Integer userId, String status) {
        StringBuilder sql = new StringBuilder(
            "SELECT br.*, b.book_name, b.isbn, u.username " +
            "FROM borrow_record br " +
            "LEFT JOIN book b ON br.book_id = b.id " +
            "LEFT JOIN user u ON br.user_id = u.id " +
            "WHERE br.user_id = ?"
        );
        
        List<Object> params = new ArrayList<>();
        params.add(userId);
        
        if (status != null && !"全部".equals(status)) {
            sql.append(" AND br.status = ?");
            params.add(status);
        }
        
        sql.append(" ORDER BY br.borrow_date DESC");
        
        return (List<BorrowRecord>) queryList(sql.toString(), params.toArray(), new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                List<BorrowRecord> list = new ArrayList<>();
                while (rs.next()) {
                    BorrowRecord record = new BorrowRecord();
                    record.setId(rs.getInt("id"));
                    record.setUserId(rs.getInt("user_id"));
                    record.setBookId(rs.getInt("book_id"));
                    record.setBorrowDate(rs.getTimestamp("borrow_date"));
                    record.setDueDate(rs.getTimestamp("due_date"));
                    record.setReturnDate(rs.getTimestamp("return_date"));
                    record.setOverdueDays(rs.getInt("overdue_days"));
                    record.setOverdueFee(rs.getBigDecimal("overdue_fee"));
                    record.setStatus(rs.getString("status"));
                    record.setBookName(rs.getString("book_name"));
                    record.setIsbn(rs.getString("isbn"));
                    record.setUsername(rs.getString("username"));
                    list.add(record);
                }
                return list;
            }
        });
    }

    // 6. 图书借阅排行榜（按月/按季度）
    public List<Object[]> getBookBorrowRank(String timeType) {
        String dateFormat = "month".equals(timeType) ? "%Y-%m" : "%Y-%q";
        String sql = 
            "SELECT b.book_name, b.isbn, COUNT(br.id) AS borrow_count " +
            "FROM borrow_record br " +
            "LEFT JOIN book b ON br.book_id = b.id " +
            "GROUP BY b.id, DATE_FORMAT(br.borrow_date, '" + dateFormat + "') " +
            "ORDER BY borrow_count DESC LIMIT 10";
        
        return (List<Object[]>) queryList(sql, null, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                List<Object[]> list = new ArrayList<>();
                while (rs.next()) {
                    list.add(new Object[]{
                        rs.getString("book_name"),
                        rs.getString("isbn"),
                        rs.getInt("borrow_count")
                    });
                }
                return list;
            }
        });
    }

    // 7. 用户借阅排行榜（按月/按季度）
    public List<Object[]> getUserBorrowRank(String timeType) {
        String dateFormat = "month".equals(timeType) ? "%Y-%m" : "%Y-%q";
        String sql = 
            "SELECT u.username, COUNT(br.id) AS borrow_count " +
            "FROM borrow_record br " +
            "LEFT JOIN user u ON br.user_id = u.id " +
            "GROUP BY u.id, DATE_FORMAT(br.borrow_date, '" + dateFormat + "') " +
            "ORDER BY borrow_count DESC LIMIT 10";
        
        return (List<Object[]>) queryList(sql, null, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                List<Object[]> list = new ArrayList<>();
                while (rs.next()) {
                    list.add(new Object[]{
                        rs.getString("username"),
                        rs.getInt("borrow_count")
                    });
                }
                return list;
            }
        });
    }

    // 8. 查询所有未归还的借阅记录
    public List<BorrowRecord> getUnreturnedRecords() {
        String sql = 
            "SELECT br.*, b.book_name, b.isbn, u.username " +
            "FROM borrow_record br " +
            "LEFT JOIN book b ON br.book_id = b.id " +
            "LEFT JOIN user u ON br.user_id = u.id " +
            "WHERE br.status = 'borrowed' " +
            "ORDER BY br.due_date ASC";
        
        return (List<BorrowRecord>) queryList(sql, null, new ResultSetHandler() {
            @Override
            public Object handle(ResultSet rs) throws SQLException {
                List<BorrowRecord> list = new ArrayList<>();
                while (rs.next()) {
                    BorrowRecord record = new BorrowRecord();
                    record.setId(rs.getInt("id"));
                    record.setUserId(rs.getInt("user_id"));
                    record.setBookId(rs.getInt("book_id"));
                    record.setBorrowDate(rs.getTimestamp("borrow_date"));
                    record.setDueDate(rs.getTimestamp("due_date"));
                    record.setReturnDate(rs.getTimestamp("return_date"));
                    record.setOverdueDays(rs.getInt("overdue_days"));
                    record.setOverdueFee(rs.getBigDecimal("overdue_fee"));
                    record.setStatus(rs.getString("status"));
                    record.setBookName(rs.getString("book_name"));
                    record.setIsbn(rs.getString("isbn"));
                    record.setUsername(rs.getString("username"));
                    list.add(record);
                }
                return list;
            }
        });
    }

    // 9. 检查用户是否已借阅该书
    public boolean hasBorrowedBook(Integer userId, Integer bookId) {
        String sql = "SELECT COUNT(*) FROM borrow_record WHERE user_id = ? AND book_id = ? AND status = 'borrowed'";
        Object[] params = {userId, bookId};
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

    // 10. 获取用户当前借阅数量
    public int getUserBorrowCount(Integer userId) {
        String sql = "SELECT COUNT(*) FROM borrow_record WHERE user_id = ? AND status = 'borrowed'";
        Object[] params = {userId};
        Integer count = (Integer) queryOne(sql, params, new ResultSetHandler() {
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
 // 在BorrowRecordDAO类中添加以下方法：

 // 11. 获取今日借阅数量
 public int getTodayBorrowCount() {
     String sql = "SELECT COUNT(*) FROM borrow_record WHERE DATE(borrow_date) = CURDATE()";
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

 // 12. 获取逾期未还数量
 public int getOverdueCount() {
     String sql = "SELECT COUNT(*) FROM borrow_record WHERE status = 'borrowed' AND due_date < CURDATE()";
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