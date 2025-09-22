/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80030
 Source Host           : localhost:3306
 Source Schema         : ty_db

 Target Server Type    : MySQL
 Target Server Version : 80030
 File Encoding         : 65001

 Date: 15/06/2025 01:38:28
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cartitem
-- ----------------------------
DROP TABLE IF EXISTS `cartitem`;
CREATE TABLE `cartitem`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `price` int NULL DEFAULT NULL,
  `quantity` int NULL DEFAULT NULL,
  `image` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '1',
  PRIMARY KEY (`id`, `name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cartitem
-- ----------------------------
INSERT INTO `cartitem` VALUES (11, 'ceshi111', 1111, 1, NULL);
INSERT INTO `cartitem` VALUES (12, 'ceshi1', 111, 11, 'uploads/1749916985380.jpg');
INSERT INTO `cartitem` VALUES (13, 'ceshi2', 222, 1, NULL);

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `gender` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `city` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `email`(`email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, '111@qq.com', '698d51a19d8a121ce581499d7b701668', 'male', 'beijing', '2025-06-11 22:13:09');
INSERT INTO `users` VALUES (2, '1234567@qq.com', 'e10adc3949ba59abbe56e057f20f883e', 'male', 'beijing', '2025-06-14 23:05:01');
INSERT INTO `users` VALUES (3, '1234@qq.com', '81dc9bdb52d04dc20036dbd8313ed055', 'male', 'guangzhou', '2025-06-14 23:08:27');
INSERT INTO `users` VALUES (4, '7777777@qq.com', 'dc0fa7df3d07904a09288bd2d2bb5f40', 'male', 'shenzhen', '2025-06-14 23:11:56');
INSERT INTO `users` VALUES (5, '888@qq.com', '0a113ef6b61820daa5611c870ed8d5ee', 'male', 'shanghai', '2025-06-14 23:21:30');
INSERT INTO `users` VALUES (6, '999999999@qq.com', 'c8c605999f3d8352d7bb792cf3fdb25b', 'male', 'guangzhou', '2025-06-14 23:29:24');
INSERT INTO `users` VALUES (7, '999@qq.com', 'b706835de79a2b4e80506f582af3676a', 'male', 'guangzhou', '2025-06-15 00:01:52');
INSERT INTO `users` VALUES (8, '44@qq.com', 'f7177163c833dff4b38fc8d2872f1ec6', 'male', 'beijing', '2025-06-15 00:52:05');

SET FOREIGN_KEY_CHECKS = 1;
