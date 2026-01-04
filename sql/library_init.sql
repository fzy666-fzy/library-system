-- 创建数据库
DROP DATABASE IF EXISTS library_management;
CREATE DATABASE library_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE library_management;

-- 用户表
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` INT(11) PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码（BCrypt加密）',
  `real_name` VARCHAR(50) NOT NULL COMMENT '真实姓名',
  `email` VARCHAR(100) NOT NULL UNIQUE COMMENT '邮箱',
  `phone` VARCHAR(20) NOT NULL UNIQUE COMMENT '手机号',
  `role` VARCHAR(20) NOT NULL DEFAULT 'reader' COMMENT '角色：admin/reader',
  `status` VARCHAR(20) NOT NULL DEFAULT 'normal' COMMENT '状态：normal/disabled',
  `register_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  INDEX `idx_username` (`username`),
  INDEX `idx_email` (`email`),
  INDEX `idx_phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 图书表
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book` (
  `id` INT(11) PRIMARY KEY AUTO_INCREMENT COMMENT '图书ID',
  `isbn` VARCHAR(20) NOT NULL UNIQUE COMMENT 'ISBN',
  `book_name` VARCHAR(100) NOT NULL COMMENT '书名',
  `author` VARCHAR(50) COMMENT '作者',
  `publisher` VARCHAR(100) COMMENT '出版社',
  `publish_date` DATE COMMENT '出版日期',
  `location` VARCHAR(50) COMMENT '馆藏位置（A区/B区）',
  `stock` INT(11) NOT NULL DEFAULT 0 COMMENT '库存数量',
  `cover_url` VARCHAR(255) COMMENT '封面URL',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '入库时间',
  INDEX `idx_isbn` (`isbn`),
  INDEX `idx_book_name` (`book_name`),
  INDEX `idx_author` (`author`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='图书表';

-- 借阅记录表
DROP TABLE IF EXISTS `borrow_record`;
CREATE TABLE `borrow_record` (
  `id` INT(11) PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
  `user_id` INT(11) NOT NULL COMMENT '用户ID',
  `book_id` INT(11) NOT NULL COMMENT '图书ID',
  `borrow_date` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '借出日期',
  `due_date` DATETIME NOT NULL COMMENT '应还日期',
  `return_date` DATETIME COMMENT '实际还书日期',
  `overdue_days` INT(11) DEFAULT 0 COMMENT '逾期天数',
  `overdue_fee` DECIMAL(10,2) DEFAULT 0.00 COMMENT '逾期费用',
  `status` VARCHAR(20) NOT NULL DEFAULT 'borrowed' COMMENT '状态：borrowed/returned/overdue',
  FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (`book_id`) REFERENCES `book`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX `idx_user_id` (`user_id`),
  INDEX `idx_book_id` (`book_id`),
  INDEX `idx_status` (`status`),
  INDEX `idx_due_date` (`due_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='借阅记录表';

-- 插入管理员账户（密码：admin123）
INSERT INTO `user` (`username`, `password`, `real_name`, `email`, `phone`, `role`) VALUES
('admin', '$2a$10$EixZaYbB.rK4fl8x2q4E5OQOQrSQ0hTQ2j8w6K7D6G6zL7C5A4B3A2Z1', '系统管理员', 'admin@library.com', '13800138000', 'admin');

-- 插入测试读者账户（密码：123456）
INSERT INTO `user` (`username`, `password`, `real_name`, `email`, `phone`, `role`) VALUES
('reader1', '$2a$10$EixZaYbB.rK4fl8x2q4E5OQOQrSQ0hTQ2j8w6K7D6G6zL7C5A4B3A2Z1', '张三', 'zhangsan@library.com', '13800138001', 'reader'),
('reader2', '$2a$10$EixZaYbB.rK4fl8x2q4E5OQOQrSQ0hTQ2j8w6K7D6G6zL7C5A4B3A2Z1', '李四', 'lisi@library.com', '13800138002', 'reader'),
('reader3', '$2a$10$EixZaYbB.rK4fl8x2q4E5OQOQrSQ0hTQ2j8w6K7D6G6zL7C5A4B3A2Z1', '王五', 'wangwu@library.com', '13800138003', 'reader');

-- 插入测试图书数据
INSERT INTO `book` (`isbn`, `book_name`, `author`, `publisher`, `publish_date`, `location`, `stock`) VALUES
('9787111636663', 'Java编程思想', 'Bruce Eckel', '机械工业出版社', '2019-01-01', 'A区', 10),
('9787508345271', 'MySQL必知必会', 'Ben Forta', '人民邮电出版社', '2020-05-01', 'B区', 8),
('9787115428028', 'Python编程：从入门到实践', 'Eric Matthes', '人民邮电出版社', '2021-03-01', 'C区', 15),
('9787302515750', '算法导论', 'Thomas H. Cormen', '机械工业出版社', '2020-08-01', 'A区', 5),
('9787115279460', '深入理解计算机系统', 'Randal E. Bryant', '机械工业出版社', '2021-06-01', 'B区', 7);

-- 插入测试借阅记录
INSERT INTO `borrow_record` (`user_id`, `book_id`, `borrow_date`, `due_date`, `status`) VALUES
(2, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_ADD(DATE_SUB(NOW(), INTERVAL 20 DAY), INTERVAL 30 DAY), 'borrowed'),
(3, 2, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_ADD(DATE_SUB(NOW(), INTERVAL 35 DAY), INTERVAL 30 DAY), 'overdue'),
(4, 3, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_ADD(DATE_SUB(NOW(), INTERVAL 10 DAY), INTERVAL 30 DAY), 'borrowed');

-- 查看表结构
SELECT 'user表结构：';
SHOW CREATE TABLE `user`;

SELECT 'book表结构：';
SHOW CREATE TABLE `book`;

SELECT 'borrow_record表结构：';
SHOW CREATE TABLE `borrow_record`;

-- 查看数据
SELECT '用户数据：';
SELECT * FROM `user`;

SELECT '图书数据：';
SELECT * FROM `book`;

SELECT '借阅记录：';
SELECT * FROM `borrow_record`;