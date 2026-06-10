/*
Navicat MySQL Data Transfer

Source Server         : mysqlconnection
Source Server Version : 50549
Source Host           : localhost:3306
Source Database       : bookstore

Target Server Type    : MYSQL
Target Server Version : 50549
File Encoding         : 65001

Date: 2025-03-27 07:18:09
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for account
-- ----------------------------
DROP TABLE IF EXISTS `account`;
CREATE TABLE `account` (
  `userid` varchar(80) NOT NULL,
  `email` varchar(80) NOT NULL,
  `firstname` varchar(80) DEFAULT NULL,
  `lastname` varchar(80) DEFAULT NULL,
  `status` varchar(2) DEFAULT NULL,
  `addr1` varchar(80) DEFAULT NULL,
  `addr2` varchar(40) DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `state` varchar(80) DEFAULT NULL,
  `zip` varchar(20) DEFAULT NULL,
  `country` varchar(20) DEFAULT NULL,
  `phone` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of account
-- ----------------------------
INSERT INTO `account` VALUES ('bookstore', '823160453@qq.com', 'Duo', 'shilin', '1', '河南科技大学', '河南科技大学', '涧西区', '洛阳市', '河南', '中国', '17080035676');
INSERT INTO `account` VALUES ('demo1', '121122121', null, null, null, null, null, null, null, null, null, null);
INSERT INTO `account` VALUES ('Duosl', '823160453@qq.com', '多', '世林', '1', '河南科技大学', 'a河南科技大学', '涧西区', '洛阳市', '河南', '中国', '17080035676');
INSERT INTO `account` VALUES ('test1', '123456', null, null, null, null, null, null, null, null, null, null);
INSERT INTO `account` VALUES ('test3', '123456', null, null, null, null, null, null, null, null, null, null);
INSERT INTO `account` VALUES ('zhang', 'zhang@live.cn', '张', '小萱', '1', '1#101', '洛龙区', '洛阳市', '河南省', '471000', '中国', '13613808138');

-- ----------------------------
-- Table structure for bannerdata
-- ----------------------------
DROP TABLE IF EXISTS `bannerdata`;
CREATE TABLE `bannerdata` (
  `favcategory` varchar(80) NOT NULL,
  `bannername` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`favcategory`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of bannerdata
-- ----------------------------

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category` (
  `catid` varchar(10) NOT NULL,
  `name` varchar(80) DEFAULT NULL,
  `descn` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`catid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES ('01', '网络文学', '关于网络文学的书籍');
INSERT INTO `category` VALUES ('02', '编程类', '关于编程类的书籍');
INSERT INTO `category` VALUES ('03', '文学类', '关于文学类的书籍');
INSERT INTO `category` VALUES ('04', '艺术类', '关于艺术类的书籍');
INSERT INTO `category` VALUES ('05', '农业技术类', '关于农业技术类的书籍');
INSERT INTO `category` VALUES ('06', '航空航天类', '关于航空航天类的书籍');
INSERT INTO `category` VALUES ('07', '电子图书类', '关于电子图书类的书籍');
INSERT INTO `category` VALUES ('08', '交通运输类', '关于交通运输类的书籍');
INSERT INTO `category` VALUES ('09', '工业技术类', '关于工业技术类的书籍');
INSERT INTO `category` VALUES ('10', '环境科学类', '关于环境科学类的书籍');

-- ----------------------------
-- Table structure for inventory
-- ----------------------------
DROP TABLE IF EXISTS `inventory`;
CREATE TABLE `inventory` (
  `itemid` varchar(10) NOT NULL,
  `qty` int(11) NOT NULL,
  PRIMARY KEY (`itemid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of inventory
-- ----------------------------
INSERT INTO `inventory` VALUES ('1002', '0');
INSERT INTO `inventory` VALUES ('1003', '943');
INSERT INTO `inventory` VALUES ('1004', '922');
INSERT INTO `inventory` VALUES ('1005', '947');
INSERT INTO `inventory` VALUES ('1006', '945');
INSERT INTO `inventory` VALUES ('1007', '933');
INSERT INTO `inventory` VALUES ('1008', '1111');
INSERT INTO `inventory` VALUES ('1009', '945');
INSERT INTO `inventory` VALUES ('1010', '1123');
INSERT INTO `inventory` VALUES ('1011', '900');
INSERT INTO `inventory` VALUES ('1012', '900');
INSERT INTO `inventory` VALUES ('1013', '900');
INSERT INTO `inventory` VALUES ('1014', '900');

-- ----------------------------
-- Table structure for item
-- ----------------------------
DROP TABLE IF EXISTS `item`;
CREATE TABLE `item` (
  `itemid` varchar(10) NOT NULL,
  `productid` varchar(10) NOT NULL,
  `listprice` decimal(10,2) DEFAULT NULL,
  `unitcost` decimal(10,2) DEFAULT NULL,
  `supplier` int(11) DEFAULT NULL,
  `status` varchar(2) DEFAULT NULL,
  `attr1` varchar(80) DEFAULT NULL,
  `attr2` varchar(80) DEFAULT NULL,
  `attr3` varchar(80) DEFAULT NULL,
  `attr4` varchar(80) DEFAULT NULL,
  `attr5` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `fk_item_2` (`supplier`),
  KEY `itemProd` (`productid`),
  CONSTRAINT `fk_item_1` FOREIGN KEY (`productid`) REFERENCES `product` (`productid`),
  CONSTRAINT `fk_item_2` FOREIGN KEY (`supplier`) REFERENCES `supplier` (`suppid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of item
-- ----------------------------
INSERT INTO `item` VALUES ('1002', '1002', '66.00', '50.00', null, '1', '第1版', null, null, 'img/small01.jpg', null);
INSERT INTO `item` VALUES ('1003', '1003', '58.00', '36.00', null, '1', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1004', '1004', '62.00', '40.00', null, '0', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1005', '1005', '38.00', '28.00', null, '1', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1006', '1006', '123.00', '88.00', null, '0', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1007', '1007', '48.00', '35.00', null, '1', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1008', '1008', '33.00', '22.00', null, '1', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1009', '1009', '160.00', '130.00', null, '1', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1010', '1010', '178.00', '99.00', null, '1', '第2版', null, null, null, null);
INSERT INTO `item` VALUES ('1011', '1028', '29.80', '29.80', null, '1', '高等学校计算机应用规划教材', null, null, null, null);
INSERT INTO `item` VALUES ('1012', '1028', '35.00', '35.00', null, '1', '21世纪高等学校规划教材', null, null, null, null);
INSERT INTO `item` VALUES ('1013', '1028', '19.95', '19.95', null, '1', '基础教程系列', null, null, null, null);
INSERT INTO `item` VALUES ('1014', '1028', '21.50', '21.50', null, '1', '第2版', null, null, null, null);

-- ----------------------------
-- Table structure for lineitem
-- ----------------------------
DROP TABLE IF EXISTS `lineitem`;
CREATE TABLE `lineitem` (
  `orderid` int(11) NOT NULL,
  `linenum` int(11) NOT NULL,
  `itemid` varchar(10) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unitprice` decimal(10,2) NOT NULL,
  PRIMARY KEY (`orderid`,`linenum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of lineitem
-- ----------------------------
INSERT INTO `lineitem` VALUES ('5001', '1001', '1002', '1', '66.00');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `orderid` int(11) NOT NULL,
  `userid` varchar(80) NOT NULL,
  `orderdate` date DEFAULT NULL,
  `shipaddr1` varchar(80) DEFAULT NULL,
  `shipaddr2` varchar(80) DEFAULT NULL,
  `shipcity` varchar(80) DEFAULT NULL,
  `shipstate` varchar(80) DEFAULT NULL,
  `shipzip` varchar(20) DEFAULT NULL,
  `shipcountry` varchar(20) DEFAULT NULL,
  `billaddr1` varchar(80) DEFAULT NULL,
  `billaddr2` varchar(80) DEFAULT NULL,
  `billcity` varchar(80) DEFAULT NULL,
  `billstate` varchar(80) DEFAULT NULL,
  `billzip` varchar(20) DEFAULT NULL,
  `billcountry` varchar(20) DEFAULT NULL,
  `courier` varchar(80) DEFAULT NULL,
  `totalprice` decimal(10,2) DEFAULT NULL,
  `billtofirstname` varchar(80) DEFAULT NULL,
  `billtolastname` varchar(80) DEFAULT NULL,
  `shiptofirstname` varchar(80) DEFAULT NULL,
  `shiptolastname` varchar(80) DEFAULT NULL,
  `creditcard` varchar(80) DEFAULT NULL,
  `exprdate` varchar(7) DEFAULT NULL,
  `cardtype` varchar(80) DEFAULT NULL,
  `locale` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`orderid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES ('1001', '11', '2001-01-01', null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null);
INSERT INTO `orders` VALUES ('5001', 'Burson', '2021-04-15', '1#101', '郑州', '中原区', '郑州市', '河南省', '中国', '1#101', '郑州', '中原区', '郑州市', '河南省', '中国', 'UPS', '12.00', '张', '小萱', 'null', 'null', '41231212112112345', '12/2038', '建设银行', 'aaa');

-- ----------------------------
-- Table structure for orderstatus
-- ----------------------------
DROP TABLE IF EXISTS `orderstatus`;
CREATE TABLE `orderstatus` (
  `orderid` int(11) NOT NULL,
  `linenum` int(11) NOT NULL,
  `timestamp` date DEFAULT NULL,
  `status` varchar(2) DEFAULT NULL,
  PRIMARY KEY (`orderid`,`linenum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of orderstatus
-- ----------------------------
INSERT INTO `orderstatus` VALUES ('5001', '1001', '2021-04-15', 'p');

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product` (
  `productid` varchar(10) NOT NULL,
  `category` varchar(10) NOT NULL,
  `name` varchar(80) DEFAULT NULL,
  `descn` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`productid`),
  KEY `productCat` (`category`),
  KEY `productName` (`name`),
  CONSTRAINT `fk_product_1` FOREIGN KEY (`category`) REFERENCES `category` (`catid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of product
-- ----------------------------
INSERT INTO `product` VALUES ('1002', '02', 'java web开发', '网络开发');
INSERT INTO `product` VALUES ('1003', '03', '文学基础课程', '精品图书');
INSERT INTO `product` VALUES ('1004', '04', '艺术基础课程', '精品图书');
INSERT INTO `product` VALUES ('1005', '05', '由浅入深的了解农业技术', '精品图书');
INSERT INTO `product` VALUES ('1006', '06', '如何做一个优秀的宇航员', '精品图书');
INSERT INTO `product` VALUES ('1007', '07', '大主宰', '精品图书');
INSERT INTO `product` VALUES ('1008', '08', '驾考宝典', '精品图书');
INSERT INTO `product` VALUES ('1009', '09', '工业技术基础课程', '精品图书');
INSERT INTO `product` VALUES ('1010', '10', '环境保护', '精品图书');
INSERT INTO `product` VALUES ('1011', '03', '中国艺术', '精品图书');
INSERT INTO `product` VALUES ('1013', '03', '中国艺术', '精品图书');
INSERT INTO `product` VALUES ('1014', '02', 'Bootstrap前端开发', '前端技术');
INSERT INTO `product` VALUES ('1015', '02', 'Web应用技术指南', '网络开发');
INSERT INTO `product` VALUES ('1016', '02', 'jQuery程序设计基础教程', '前端技术');
INSERT INTO `product` VALUES ('1017', '02', 'Java程序设计基础教程', 'Java技术');
INSERT INTO `product` VALUES ('1018', '02', '基于HTML5的网页设计及应用', '前端技术');
INSERT INTO `product` VALUES ('1019', '02', 'Ajax+JSP网站开发从入门到精通', '精品图书');
INSERT INTO `product` VALUES ('1020', '02', 'JSP完全学习手册', '方便自学');
INSERT INTO `product` VALUES ('1021', '02', 'JSP动态网站开发实践教程', '精品图书');
INSERT INTO `product` VALUES ('1022', '02', 'JSP基础与案例开发详解', '精品图书');
INSERT INTO `product` VALUES ('1023', '02', 'Java Web开发基础', '精品图书');
INSERT INTO `product` VALUES ('1024', '02', 'JSP程序设计实例教程', '精品图书');
INSERT INTO `product` VALUES ('1025', '02', 'jsp程序设计', '精品图书');
INSERT INTO `product` VALUES ('1026', '02', 'JSP动态网站开发实践教程', '精品图书');
INSERT INTO `product` VALUES ('1027', '02', 'HTML网页设计参考手册', '前端技术');
INSERT INTO `product` VALUES ('1028', '02', 'XML基础教程', '精品图书');
INSERT INTO `product` VALUES ('1029', '02', 'XML实用教程', '精品图书');
INSERT INTO `product` VALUES ('1030', '02', 'XML网页设计实用教程', '精品图书');
INSERT INTO `product` VALUES ('1031', '02', 'XML基础及实践开发教程', '精品图书');
INSERT INTO `product` VALUES ('1032', '02', 'XML基础与Ajax实践教程', '精品图书');
INSERT INTO `product` VALUES ('1033', '02', 'XML实用技术自学经典', '精品图书');
INSERT INTO `product` VALUES ('1034', '02', 'XML技术应用', '精品图书');
INSERT INTO `product` VALUES ('1035', '02', 'XML技术与应用教程', '精品图书');
INSERT INTO `product` VALUES ('1036', '01', '长生界', '111');
INSERT INTO `product` VALUES ('1037', '01', '斗罗大陆', '111');
INSERT INTO `product` VALUES ('1038', '01', '明朝那些事', '111');
INSERT INTO `product` VALUES ('1039', '01', '倚天屠龙', '111');
INSERT INTO `product` VALUES ('1040', '02', '111', '111');
INSERT INTO `product` VALUES ('1041', '02', '111', '111');
INSERT INTO `product` VALUES ('1042', '02', '111', '111');
INSERT INTO `product` VALUES ('1043', '02', '111', '111');
INSERT INTO `product` VALUES ('1044', '02', '111', '111');
INSERT INTO `product` VALUES ('2001', '02', 'java1', '1111');
INSERT INTO `product` VALUES ('2002', '02', 'java2', '1111');

-- ----------------------------
-- Table structure for profile
-- ----------------------------
DROP TABLE IF EXISTS `profile`;
CREATE TABLE `profile` (
  `userid` varchar(80) NOT NULL,
  `langpref` varchar(80) NOT NULL,
  `favcategory` varchar(30) DEFAULT NULL,
  `mylistopt` tinyint(1) DEFAULT NULL,
  `banneropt` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of profile
-- ----------------------------

-- ----------------------------
-- Table structure for sequence
-- ----------------------------
DROP TABLE IF EXISTS `sequence`;
CREATE TABLE `sequence` (
  `name` varchar(30) NOT NULL,
  `nextid` int(11) NOT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sequence
-- ----------------------------

-- ----------------------------
-- Table structure for signon
-- ----------------------------
DROP TABLE IF EXISTS `signon`;
CREATE TABLE `signon` (
  `userid` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(9) NOT NULL,
  `password` varchar(9) NOT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of signon
-- ----------------------------
INSERT INTO `signon` VALUES ('1', '3001', '3001');
INSERT INTO `signon` VALUES ('2', '3002', '3002');
INSERT INTO `signon` VALUES ('3', '3003', '3003');
INSERT INTO `signon` VALUES ('4', '3004', '3004');
INSERT INTO `signon` VALUES ('5', '3005', '3005');
INSERT INTO `signon` VALUES ('6', 'a', '123');
INSERT INTO `signon` VALUES ('7', 'bookstore', 'm123');
INSERT INTO `signon` VALUES ('8', 'demo1', 'demo1');
INSERT INTO `signon` VALUES ('9', 'jack1', '1234');
INSERT INTO `signon` VALUES ('10', 'jack2', '1234');
INSERT INTO `signon` VALUES ('11', 'lisi', 'm123');
INSERT INTO `signon` VALUES ('12', 'm001', 'm001');
INSERT INTO `signon` VALUES ('13', 'm002', 'm002');
INSERT INTO `signon` VALUES ('14', 'm003', 'm003');
INSERT INTO `signon` VALUES ('15', 's001', 's001');
INSERT INTO `signon` VALUES ('16', 's002', 's002');
INSERT INTO `signon` VALUES ('17', 's003', 's003');
INSERT INTO `signon` VALUES ('18', 'test1', 'test123');
INSERT INTO `signon` VALUES ('19', 'test2', 'test123');
INSERT INTO `signon` VALUES ('20', 'test3', 'test123');
INSERT INTO `signon` VALUES ('21', 'wangwu', 'm123');
INSERT INTO `signon` VALUES ('22', 'xiaohong', 'm123');
INSERT INTO `signon` VALUES ('23', 'xiaozhang', 'm123');
INSERT INTO `signon` VALUES ('24', 'zhang', 'm123');
INSERT INTO `signon` VALUES ('25', 'zhangsan', 'm123');
INSERT INTO `signon` VALUES ('27', 'jack3', '1234');
INSERT INTO `signon` VALUES ('28', 'jack4', '1234');
INSERT INTO `signon` VALUES ('30', 'jack5', '1234');
INSERT INTO `signon` VALUES ('32', 'jack6', '1234');
INSERT INTO `signon` VALUES ('34', 'jack7', '1234');
INSERT INTO `signon` VALUES ('36', 'jack8', '1234');
INSERT INTO `signon` VALUES ('38', 'jack9', '1234');
INSERT INTO `signon` VALUES ('39', 'jack10', '1234');
INSERT INTO `signon` VALUES ('41', 'jack11', '1234');
INSERT INTO `signon` VALUES ('42', 'jack20', '12345');
INSERT INTO `signon` VALUES ('43', 'jack30', '12345');
INSERT INTO `signon` VALUES ('47', 'jack40', '12345');
INSERT INTO `signon` VALUES ('48', 's005', 's005');

-- ----------------------------
-- Table structure for supplier
-- ----------------------------
DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier` (
  `suppid` int(11) NOT NULL,
  `name` varchar(80) DEFAULT NULL,
  `status` varchar(2) NOT NULL,
  `addr1` varchar(80) DEFAULT NULL,
  `addr2` varchar(80) DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `state` varchar(80) DEFAULT NULL,
  `zip` varchar(5) DEFAULT NULL,
  `phone` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`suppid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of supplier
-- ----------------------------

-- ----------------------------
-- View structure for test1
-- ----------------------------
DROP VIEW IF EXISTS `test1`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost`  VIEW `test1` AS select * from signon ;

-- ----------------------------
-- View structure for test2
-- ----------------------------
DROP VIEW IF EXISTS `test2`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost`  VIEW `test2` AS select * from test1 ;
