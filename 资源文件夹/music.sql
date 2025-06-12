/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : music

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 02/04/2023 14:18:09
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '密码',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `sex` tinyint NULL DEFAULT NULL COMMENT '性别',
  `introduction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '个性签名',
  `birthday` datetime NULL DEFAULT NULL COMMENT '生日',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '后台管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, '123@qq.com', 'e10adc3949ba59abbe56e057f20f883e', 'jack-tom', NULL, 1, '暂时还没想好...', '2022-10-20 11:14:48', '2023-03-26 14:23:15');
INSERT INTO `admin` VALUES (2, '456@qq.com', 'f379eaf3c831b04de153469d1bec345e', 'mary', NULL, 0, '暂时还没想好...', '2022-10-20 11:18:12', '2023-03-26 14:23:26');

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '轮播图地址',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新者',
  `is_show` tinyint NULL DEFAULT NULL COMMENT '是否显示',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banner
-- ----------------------------

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `consumer_id` int NULL DEFAULT NULL COMMENT '用户id',
  `type` tinyint NULL DEFAULT NULL COMMENT '评论类型(0：歌曲 1：歌单)',
  `song_id` int NULL DEFAULT NULL COMMENT '歌曲id',
  `song_list_id` int NULL DEFAULT NULL COMMENT '歌单id',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '评论时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评论内容',
  `up` int NULL DEFAULT 0 COMMENT '评论点赞数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '评论' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (19, 2, 1, NULL, 1, '2022-11-19 21:46:58', '2022-11-19 21:46:58', '超级喜欢', 1);

-- ----------------------------
-- Table structure for consumer
-- ----------------------------
DROP TABLE IF EXISTS `consumer`;
CREATE TABLE `consumer`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号',
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '密码',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `sex` tinyint NULL DEFAULT NULL COMMENT '0 男 1女 3保密',
  `phone` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号码',
  `email` char(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `birthday` datetime NULL DEFAULT NULL COMMENT '生日',
  `introduction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '个性签名',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地区',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '前端用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of consumer
-- ----------------------------
INSERT INTO `consumer` VALUES (2, '2279915703@qq.com', 'f379eaf3c831b04de153469d1bec345e', '小熊奶糖', 'images/avatar/b237b55e-36e0-4f3b-bcbf-c6ac0b42df201668842513873.jpg', 0, '15023083645', '2279915703@qq.com', '2001-05-20 00:00:00', '爱意东升西落，浪漫至死不渝', '北京市朝阳区', '2022-11-06 17:35:03', '2022-11-19 16:39:30');
INSERT INTO `consumer` VALUES (8, '123@qq.ocm', 'e10adc3949ba59abbe56e057f20f883e', '紫菜蛋花汤', 'images/avatar/avatar.jpg', 1, '15223457895', '123@qq.ocm', '2022-11-24 00:00:00', '暂无', '重庆市', '2022-11-07 16:32:29', '2022-11-07 16:32:29');
INSERT INTO `consumer` VALUES (9, '121@qq.com', 'e10adc3949ba59abbe56e057f20f883e', '小熊饼干', 'images/avatar/avatar.jpg', 1, '15232456325', '121@qq.com', '2022-11-07 00:00:00', 'dasdad', 'das', '2022-11-07 17:06:50', '2022-11-19 19:22:39');
INSERT INTO `consumer` VALUES (13, '123456@qq.com', 'f379eaf3c831b04de153469d1bec345e', '紫菜蛋花汤', 'images/avatar/40dca324-bbfe-44eb-9d35-13767de406d51668842513869.jpg', 1, '15023083645', '123456@qq.com', '2022-11-30 00:00:00', '爱意东升西落，浪漫至死不渝', '重庆市渝北区', '2022-11-14 14:51:08', '2022-11-19 16:29:20');
INSERT INTO `consumer` VALUES (15, 'x', 'e10adc3949ba59abbe56e057f20f883e', NULL, 'images/avatar/avatar.jpg', 0, NULL, 'x', NULL, NULL, NULL, '2022-11-22 13:15:38', '2022-11-22 13:15:38');
INSERT INTO `consumer` VALUES (16, '456@qq.com', 'e10adc3949ba59abbe56e057f20f883e', NULL, 'images/avatar/avatar.jpg', 0, NULL, '456@qq.com', NULL, NULL, NULL, '2022-11-22 13:17:42', '2022-11-22 13:17:42');
INSERT INTO `consumer` VALUES (17, '123456789', 'e10adc3949ba59abbe56e057f20f883e', NULL, 'images/avatar/avatar.jpg', 0, NULL, '123456789', NULL, NULL, NULL, '2022-11-22 13:29:13', '2022-11-22 13:29:13');

-- ----------------------------
-- Table structure for favorite
-- ----------------------------
DROP TABLE IF EXISTS `favorite`;
CREATE TABLE `favorite`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `consumer_id` int NULL DEFAULT NULL COMMENT '用户id',
  `type` tinyint NULL DEFAULT NULL COMMENT '收藏类型(0：歌曲 1：歌单)',
  `song_id` int NULL DEFAULT NULL COMMENT '歌曲id',
  `song_list_id` int NULL DEFAULT NULL COMMENT '歌单id',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '收藏时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '收藏' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of favorite
-- ----------------------------

-- ----------------------------
-- Table structure for list_song
-- ----------------------------
DROP TABLE IF EXISTS `list_song`;
CREATE TABLE `list_song`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `song_id` int NULL DEFAULT NULL COMMENT '歌曲id',
  `song_list_id` int NULL DEFAULT NULL COMMENT '歌单id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '歌单包含的歌曲列表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of list_song
-- ----------------------------
INSERT INTO `list_song` VALUES (3, 17, 4);
INSERT INTO `list_song` VALUES (7, 6, 1);
INSERT INTO `list_song` VALUES (8, 19, 1);
INSERT INTO `list_song` VALUES (9, 21, 9);

-- ----------------------------
-- Table structure for ranks
-- ----------------------------
DROP TABLE IF EXISTS `ranks`;
CREATE TABLE `ranks`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `song_list_id` int NULL DEFAULT NULL COMMENT '歌单id',
  `consumer_id` int NULL DEFAULT NULL COMMENT '用户id',
  `score` int NULL DEFAULT NULL COMMENT '评价分数 0~10',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `consumer_id`(`song_list_id`, `consumer_id`) USING BTREE COMMENT '如果用户已经对歌单进行了评价，则不能再次评价'
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '歌单评分' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ranks
-- ----------------------------
INSERT INTO `ranks` VALUES (1, 1, 13, 8, '2022-11-15 13:45:53');
INSERT INTO `ranks` VALUES (6, 4, 13, 6, '2022-11-15 14:33:32');
INSERT INTO `ranks` VALUES (11, 4, 2, 6, '2022-11-15 14:30:20');
INSERT INTO `ranks` VALUES (12, 1, 2, 7, '2022-11-15 14:30:34');

-- ----------------------------
-- Table structure for singer
-- ----------------------------
DROP TABLE IF EXISTS `singer`;
CREATE TABLE `singer`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌手',
  `sex` tinyint NULL DEFAULT NULL COMMENT '0男 1女 3保密',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `birthday` datetime NULL DEFAULT NULL COMMENT '生日',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地区',
  `introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '简介',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 78 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '歌手' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of singer
-- ----------------------------
INSERT INTO `singer` VALUES (1, '周杰伦', 0, 'images/singerPic/b4f10bb0-241e-4f4b-a6b3-07d7f2d4086fzjl.png', '1979-01-18 00:00:00', '中国大陆', '四届世界音乐大奖最畅销亚洲艺人、中华区8次年度销量冠军（最多）、悉尼演唱会票房美国公告牌第二、美国CNN亚洲最具影响力人物、2012年福布斯中国名人榜第一、MTV日本录影带奖亚洲杰出艺人、两届MTV亚洲大奖最受欢迎艺人、连续7年IFPI十大销量国语唱片、华语乐坛十年领袖人物、华语乐坛十年最佳男歌手、中国十大青年领袖、MTV亚洲大奖最受欢迎男歌手、美国MTV电影最佳新人提名、世界十大鬼才音乐人之一、QQ音乐年度盛典最佳全能艺人\n\n简介：周杰伦（Jay Chou），1979年1月18日出生于台湾省新北市，华语流行男歌手、演员、词曲创作人、MV及电影导演、编剧及制作人。2000年被吴宗宪发掘，发行首张个人专辑《Jay》。');
INSERT INTO `singer` VALUES (3, '王靖雯', 1, 'images/singerPic/17787b2c-d447-455c-9fa1-5317f68a28fcwjw.png', '2001-04-05 00:00:00', '中国', '王靖雯，曾用艺名王靖雯不胖，2001年4月5日出生于黑龙江省。歌手、原创音乐人、00后实力唱将。《中国好声音2021》全国亚军。');
INSERT INTO `singer` VALUES (4, '队长', 0, 'images/singerPic/11013871-6a7b-4440-ba41-9ab55da425c9dz.png', '1994-04-14 00:00:00', '中国', '队长(YoungCaptain)，1994年4月14日出生于贵州贵阳市，唱作人、音乐制作人、MV导演。');
INSERT INTO `singer` VALUES (77, '小咪', 0, 'images/singerPic/b47b8fbc-b5e4-42db-b8df-ceede97c4138xm.png', '2002-04-20 00:00:00', '中国', '小咪，本名朱宏雨，于2002年4月20日出生于重庆市，内地新生代原创歌手。《明日创作计划》选手。2018年11月19日发行首支个人原创单曲《即兴》，发布当天评论直接过万，小咪也自此走进大众的视野，同年12月25日发布原创《自己》。');
INSERT INTO `singer` VALUES (78, 'Charlie Puth', 3, 'images/singerPic/9edf87f9-87d8-4a3a-8fe1-512af845c72fcp.png', '1991-12-02 00:00:00', '美国', '从艺历程：2011年11月4日，翻唱lady antebellum的歌曲《Need You Now》，并作为单曲发布.\n\n12月22日，发布与Emily Luther合作的原创单曲《Break Again》。\n\n2012年1月，在《艾伦秀》上演唱了《Need You Now》和《Break Again》。\n\n2013年1月14日，为泰勒·斯威夫特和哈里·斯泰尔斯的分手创作了歌曲《Two Months》。10月1日，发布个人原创专辑《Ego》，专辑中《Look At Me Now》等曲的MV也由此发布。\n\n2014年4月21日，发布单曲《Overture》及同名歌曲的MV。\n\n2015年1月，查理·普斯离开eleveneleven，并和大西洋唱片签约，由此成为正式歌手。');

-- ----------------------------
-- Table structure for song
-- ----------------------------
DROP TABLE IF EXISTS `song`;
CREATE TABLE `song`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `singer_id` int NULL DEFAULT NULL COMMENT '歌手id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌曲名称',
  `introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '歌曲简介',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌曲图片',
  `lyric` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '歌词',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌曲地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '歌曲' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of song
-- ----------------------------
INSERT INTO `song` VALUES (6, 4, '哪里都是你-队长', '哪里都是你', '2022-11-04 18:28:20', '2022-11-11 22:13:08', 'images/songPic/b3c912ad-f79b-417c-8a65-3f2c84136b01dz.png', '[00:00.00]作词 : 队长\n[00:05.01]作曲 : 队长\n[00:10.02]伴奏：Dear Cloud\n[00:15.03]从不在意别人口中的自己\n[00:21.33]她说过了一个想听花言巧语的年纪\n[00:29.55]你选择了他们口中所谓的放弃\n[00:34.98]却才发现早就丢掉了自己\n[00:44.13]特别是一个人的夜里\n[00:47.79]没人能够控制住自己\n[00:50.79]让全部回忆藏在心底泛起涟漪\n[00:58.89]你想要的是现在\n[01:02.61]而不是那遥远的未来\n[01:06.27]选择的困惑\n[01:12.51]再没人能懂你\n[01:14.52]生气的原因和哭泣的无力\n[01:19.77]最遥远的距离\n[01:27.18]忘了吧忘了吧忘了吧忘了你的所有\n[01:31.29]不过只是找了一堆美丽的理由\n[01:35.55]把你的痕迹都统统掩埋\n[01:38.07]你走过的地方只剩下思念难捱\n[01:41.91]把你藏在心头\n[01:45.24]每天每夜想你\n[01:48.96]害怕你的眼泪\n[01:52.56]没人为你抹去\n[01:55.98]不能想象没有了你的未来\n[01:59.85]你身边那位能让你过得比我更精彩I want you back\n[02:10.86]我忘掉你的所有风里雨里一直大步往前走\n[02:18.03]我又怎么能够忘掉你的温柔\n[02:25.26]换不同的场景\n[02:28.92]但哪里都是你\n[02:32.49]要怎么能忘记忘记你\n[02:38.07]所有人都知道I can\'t let you go\n[02:40.56]每个人都知道I can\'t let you go\n[02:44.16]你为什么还不知道I can\'t let you go\n[02:47.82]Baby baby I can\'t let you go\n[02:51.39]在你的心里我是怎样一个人\n[02:55.08]把话都袒露让你知道我心声\n[02:58.77]You know you know\n[03:02.70]感谢你陪我走过这一程\n[03:13.26]You know you know\n[03:15.90]感谢你陪我走过这一程\n[03:19.41]You know you know\n[03:22.53]每天多爱自己一点把恨我当成动力\n[03:26.19]别那么晚睡\n[03:29.43]我想你过的好是唯一对你放不下的\n[03:34.20]习惯吧\n[03:42.00]', 'music/ffa0d2a6-7966-4685-90e3-973416024e6c哪里都是你.mp3');
INSERT INTO `song` VALUES (17, 77, '我走后-小咪', '我走后', '2022-11-05 17:07:24', '2022-11-05 18:14:03', 'images/songPic/4c03b78a-d1d3-431c-9321-2287b7e3c053xm.png', '[00:00.000] 作词 : 小咪\r\n[00:00.036] 作曲 : 小咪\r\n[00:00.72]编曲：WJCTION\r\n[00:04.71]如果离开以后\r\n[00:10.67]得到的会是什么\r\n[00:18.48]是难过 是孤独\r\n[00:27.52]还是接着下一个\r\n[00:36.54]放不下是个借口\r\n[00:42.60]我强忍着痛\r\n[00:46.58]爱有始有终\r\n[00:50.57]我不明白牵着的手\r\n[00:59.54]怎么牵着牵着就放了\r\n[01:07.53]也许爱让此刻变成灰色\r\n[01:11.59]我们还是一如既往的冷漠\r\n[01:15.81]感受着仅存的快乐\r\n[01:23.59]回想我们走过的那些曲折\r\n[01:27.48]只有我们两个别人没法懂得\r\n[01:31.88]你说你累了 能不能放过我\r\n[01:42.00]我走了你别再难过心里有话都不想再说\r\n[01:49.96]记得以后你要快乐\r\n[01:53.36]这世界没那么多因果\r\n[01:58.03]我走后你别再想我\r\n[02:01.93]尽管有太多的不舍\r\n[02:05.57]这是你要的自由我还给你了\r\n[02:13.28]我走后总是一个人在房间里面感受无聊\r\n[02:17.82]抱怨着卑微的生活独自走在街上祈祷\r\n[02:21.76]曾经全心全意对你却没有丝毫感动\r\n[02:25.82]也许我走后才能给你自由的感受\r\n[02:29.33]曾经有那一刻是真的想把你娶回家\r\n[02:33.23]承受着社会的压力疲惫不堪倒着时差\r\n[02:37.34]想过如果有一天你还能够回心转意\r\n[02:41.30]那我也放下所有事情跟你享受一辈子甜蜜\r\n[02:48.24]我走了你别再难过心里有话都不想再说\r\n[02:55.87]记得以后你要快乐\r\n[02:59.40]这世界没那么多因果\r\n[03:04.15]我走后你别再想我\r\n[03:08.11]尽管有太多的不舍\r\n[03:11.52]这是你要的自由我还给你了\r\n[03:20.10]我们度过这幸福时刻\r\n[03:23.81]拥抱也没了也变得忐忑\r\n[03:28.03]内心不需要抉择我们只是见过\r\n[03:36.03]没了我怎么了我们竟然只是过客\r\n[03:43.34]从陌生到熟悉然后走到分离\r\n[03:51.95]放不下的原因 是因为你\r\n[04:02.45]\r\n[04:03.86]混音：WJCTION\r\n[04:04.81]策划：张宇恒\r\n[04:05.81]企宣：帅杰\r\n[04:06.88]监制：尹鸿伟\r\n[04:07.88]出品：天悦华音', 'music/8fb72dfc-e472-426c-8270-b4109995c08f我走后.mp3');
INSERT INTO `song` VALUES (18, 4, '11-队长', '11', '2022-11-05 17:10:38', '2022-11-11 22:18:59', 'images/songPic/ee0d65fe-f2aa-4732-bc4b-2090709060badz.png', '[00:00.000] 作词 : 队长/黄礼格\n[00:01.000] 作曲 : 队长/黄礼格\n[00:02.000] 编曲 : 关天天\n[00:03.000] 制作人 : 队长/高孟昊/关天天\n[00:13.81]就把我爱意都掩埋\n[00:16.94]但你能清楚的明白\n[00:20.56]靠近我 然后别离开\n[00:25.77]可是难过的却不是回忆\n[00:29.20]因为回忆里 哭泣的你\n[00:33.71]\n[00:36.02]Cause you know\n[00:38.67]爱意就像大雨落下怎么能让人不牵挂\n[00:46.22]过得好吗想说的话你能听到吗\n[00:52.41]Wow 没能陪你到最后 别再叹息皱眉头\n[01:01.48]怎么会忘掉你所有\n[01:05.12]我还在这默默的承受着 没有人附和\n[01:09.54]过了很久了么\n[01:11.33]怎么会傻到等你回来 这算什么期待\n[01:14.97]话全都变苍白\n[01:17.87]那夜的银河\n[01:19.19]是你眼里的星辰\n[01:20.99]你还记得么\n[01:22.52]最开始为你写的歌\n[01:27.10]但是这里现在只是剩下我\n[01:30.75]Wow 别走 don’t wana say good bye\n[01:37.07]好像对你的爱 永远都不能收回来\n[01:43.22]Baby I will die for you 你能清楚\n[01:49.51]Mad for you\n[01:50.10]Sad for you\n[01:50.77]Cry for you\n[01:51.63]Die for you\n[01:52.40]Die for you\n[01:53.17]Die for you\n[01:54.31]Cause you know\n[01:56.32]爱意就像大雨落下怎么能让人不牵挂\n[02:03.85]过得好吗想说的话你能听到吗\n[02:09.88]Wow 没能陪你到最后 别再叹息皱眉头\n[02:19.24]怎么会忘掉你所有\n[02:22.97]情绪难过 不知道该怎么说\n[02:26.45]视线斑驳 漫长的夜怎么过\n[02:29.77]紧紧拥抱的感觉就像发生在昨天\n[02:33.10]我拼劲全力实现对你的诺言\n[02:37.47]我像掉进漩涡\n[02:41.06]来不及难过\n[02:45.12]被吞没\n[02:45.86]Cause you know\n[02:48.41]爱意就像大雨落下怎么能让人不牵挂\n[02:55.30]过得好吗想说的话你能听到吗\n[03:02.06]Wow 没能陪你到最后 别再叹息皱眉头\n[03:11.31]怎么会忘掉你所有\n[03:14.79]\n[03:17.80]没能陪你到最后\n[03:24.44]没能陪你到最后\n[03:28.05]可我的心啊\n[03:31.22]好像总残缺\n[03:34.32]因为你已不在\n[03:36.30]你已不在\n[03:37.66]你不在身边\n[03:40.86]\n[03:40.955] 配唱制作人 : 队长/高孟昊\n[03:41.824] 和声编写 : 队长/高孟昊\n[03:42.693] 录音 : 队长/高孟昊\n[03:43.562] 和声 : 队长/黄礼格/高孟昊\n[03:44.431] 音频编辑 : 高孟昊/叶靖棠@TreeHouse Studio\n[03:45.300] 吉他 : 关天天\n[03:46.169] 贝斯 : 关天天\n[03:47.038] 混音 : Lance Powell\n[03:47.907] 母带 : 全相彦@OKmastering Studio（北京）\n[03:48.776] 营销 : 大声密谋\n[03:49.645] 总监制 : 陈国威 Andrew Chan@索尼音乐\n[03:50.514] 封面 : Vina\n[03:51.383] 文案 : 杰森\n[03:52.252] A&R : 高孟昊\n[03:53.121] 项目统筹 : 杰森/高孟昊/胡文钟\n[03:53.990] 监制 : 郑奕臣\n[03:54.859] （未经著作权人许可，不得翻唱、翻录或使用）', 'music/ebc6edca-4a9a-4df6-b540-bd9b5d9dca4d11.mp3');
INSERT INTO `song` VALUES (19, 4, 'NUNA-队长', 'NUNA', '2022-11-06 10:13:02', '2022-11-06 10:14:35', 'images/songPic/8f74fe91-7657-43c4-b432-37d16eaa5fecnuna.png', '[00:00.73]NUNA - 队长\r\n[00:00.92]作词：队长\r\n[00:01.08]作曲：队长\r\n[00:01.39]编曲：关天天\r\n[00:01.58]制作人：关天天/队长/高孟昊\r\n[00:01.76]录音：队长@Vanilla Sky Studio\r\n[00:01.92]和声：队长\r\n[00:02.08]吉他：关天天\r\n[00:02.24]贝斯：关天天\r\n[00:02.39]弦乐：国际首席爱乐乐团\r\n[00:02.55]联合制作：关天天\r\n[00:02.75]音频编辑：队长/高孟昊\r\n[00:02.89]混音：Lance Powell\r\n[00:03.08]母带 : 全相彦@OKmastering Studio\r\n[00:03.26]A&R：高孟昊\r\n[00:03.43]企划：万青青\r\n[00:03.63]项目统筹：杰森/高孟昊\r\n[00:04.23]宣推策划：大声密谋\r\n[00:04.74]总监制：陈国威 Andrew Chan@索尼音乐\r\n[00:15.42]烧酒 啤酒 兑成两杯\r\n[00:19.03]你不知道吧 我想你也会流泪\r\n[00:24.05]你好啊 你还好吗 NUNA\r\n[00:30.67]抱歉 把你 时间 全都浪费\r\n[00:34.72]直到此刻才心碎\r\n[00:37.99]你好啊 你还好吗\r\n[00:46.61]如果孤独是常态的话\r\n[00:53.2]那我可能深陷其中 不能自拔\r\n[01:00.9]也许说过了伤心的话\r\n[01:07.14]就会把你推离了我 更远一点了吧\r\n[01:14.07]我们相拥到凌晨的四点 都不想入眠\r\n[01:18.5]你和我说着你的从前\r\n[01:21.39]触碰着你的温暖的指尖\r\n[01:24.67]怎么会让你离开我身边\r\n[01:28.57]烧酒 啤酒 兑成两杯\r\n[01:31.67]你不知道吧 我想你也会流泪\r\n[01:37.31]你好啊 你还好吗 NUNA\r\n[01:42.880005]抱歉 把你 时间 全都浪费\r\n[01:47.35]直到此刻才心碎\r\n[01:51.0]你好啊 你还好吗\r\n[01:57.7]在雨下的你眼眸真美\r\n[02:02.89]风铃吹呀吹 打湿了我的心扉\r\n[02:10.23]当你在我怀里 无助流泪\r\n[02:17.15]我以为我会 再也不让你心碎\r\n[02:24.23]等你回来 等等你回来\r\n[02:27.5]有好多话 都想当面表白\r\n[02:30.87]真是奇怪 只是对你依赖\r\n[02:34.97]空白了一块\r\n[02:37.53]等你回来 等等你回来\r\n[02:40.88]有好多话 都想当面表白\r\n[02:44.75]真是奇怪 只是对你依赖\r\n[02:47.97]空白了一块\r\n[02:52.19]烧酒 啤酒 兑成两杯\r\n[02:55.31]你不知道吧 我想你也会流泪\r\n[03:00.94]你好啊 你还好吗 NUNA\r\n[03:05.96]抱歉 把你 时间 全都浪费\r\n[03:10.83]想你不止是喝醉\r\n[03:15.79]你好啊 你还好吗\r\n[03:21.31]NUNA NUNA NUNA', 'music/1145feba-99f9-41be-8cd2-f1b31f80a93aNUNA.mp3');
INSERT INTO `song` VALUES (20, 5, '12-队长', '12', '2022-11-05 17:10:38', '2022-11-11 17:15:57', 'images/songPic/ee0d65fe-f2aa-4732-bc4b-2090709060badz.png', '    [00:00.000] 作词 : 队长/黄礼格\n    [00:01.000] 作曲 : 队长/黄礼格\n    [00:02.000] 编曲 : 关天天\n    [00:03.000] 制作人 : 队长/高孟昊/关天天\n    [00:13.81]就把我爱意都掩埋\n    [00:16.94]但你能清楚的明白\n    [00:20.56]靠近我 然后别离开\n    [00:25.77]可是难过的却不是回忆\n    [00:29.20]因为回忆里 哭泣的你\n    [00:33.71]\n    [00:36.02]Cause you know\n    [00:38.67]爱意就像大雨落下怎么能让人不牵挂\n    [00:46.22]过得好吗想说的话你能听到吗\n    [00:52.41]Wow 没能陪你到最后 别再叹息皱眉头\n    [01:01.48]怎么会忘掉你所有\n    [01:05.12]我还在这默默的承受着 没有人附和\n    [01:09.54]过了很久了么\n    [01:11.33]怎么会傻到等你回来 这算什么期待\n    [01:14.97]话全都变苍白\n    [01:17.87]那夜的银河\n    [01:19.19]是你眼里的星辰\n    [01:20.99]你还记得么\n    [01:22.52]最开始为你写的歌\n    [01:27.10]但是这里现在只是剩下我\n    [01:30.75]Wow 别走 don’t wana say good bye\n    [01:37.07]好像对你的爱 永远都不能收回来\n    [01:43.22]Baby I will die for you 你能清楚\n    [01:49.51]Mad for you\n    [01:50.10]Sad for you\n    [01:50.77]Cry for you\n    [01:51.63]Die for you\n    [01:52.40]Die for you\n    [01:53.17]Die for you\n    [01:54.31]Cause you know\n    [01:56.32]爱意就像大雨落下怎么能让人不牵挂\n    [02:03.85]过得好吗想说的话你能听到吗\n    [02:09.88]Wow 没能陪你到最后 别再叹息皱眉头\n    [02:19.24]怎么会忘掉你所有\n    [02:22.97]情绪难过 不知道该怎么说\n    [02:26.45]视线斑驳 漫长的夜怎么过\n    [02:29.77]紧紧拥抱的感觉就像发生在昨天\n    [02:33.10]我拼劲全力实现对你的诺言\n    [02:37.47]我像掉进漩涡\n    [02:41.06]来不及难过\n    [02:45.12]被吞没\n    [02:45.86]Cause you know\n    [02:48.41]爱意就像大雨落下怎么能让人不牵挂\n    [02:55.30]过得好吗想说的话你能听到吗\n    [03:02.06]Wow 没能陪你到最后 别再叹息皱眉头\n    [03:11.31]怎么会忘掉你所有\n    [03:14.79]\n    [03:17.80]没能陪你到最后\n    [03:24.44]没能陪你到最后\n    [03:28.05]可我的心啊\n    [03:31.22]好像总残缺\n    [03:34.32]因为你已不在\n    [03:36.30]你已不在\n    [03:37.66]你不在身边\n    [03:40.86]\n    [03:40.955] 配唱制作人 : 队长/高孟昊\n    [03:41.824] 和声编写 : 队长/高孟昊\n    [03:42.693] 录音 : 队长/高孟昊\n    [03:43.562] 和声 : 队长/黄礼格/高孟昊\n    [03:44.431] 音频编辑 : 高孟昊/叶靖棠@TreeHouse Studio\n    [03:45.300] 吉他 : 关天天\n    [03:46.169] 贝斯 : 关天天\n    [03:47.038] 混音 : Lance Powell\n    [03:47.907] 母带 : 全相彦@OKmastering Studio（北京）\n    [03:48.776] 营销 : 大声密谋\n    [03:49.645] 总监制 : 陈国威 Andrew Chan@索尼音乐\n    [03:50.514] 封面 : Vina\n    [03:51.383] 文案 : 杰森\n    [03:52.252] A&R : 高孟昊\n    [03:53.121] 项目统筹 : 杰森/高孟昊/胡文钟\n    [03:53.990] 监制 : 郑奕臣\n    [03:54.859] （未经著作权人许可，不得翻唱、翻录或使用）', 'music/ffa0d2a6-7966-4685-90e3-973416024e6c哪里都是你.mp3');
INSERT INTO `song` VALUES (21, 1, '花海-周杰伦', '魔杰座', '2022-11-19 22:06:01', '2022-11-19 22:11:32', 'images/songPic/c594c4ae-bab0-49c7-9da7-844ff9094cafhh.png', '[00:02.00]周杰伦 - 花海\r\n[00:04.00]词：古小力，黄凌嘉 曲：周杰伦\r\n[00:06.00]www.lrcgeci.com 欢迎您的光临！\r\n[00:10.00]\r\n[00:26.82]静止了 所有的花开\r\n[00:33.27]遥远了 清晰了爱\r\n[00:39.71]天郁闷 爱却很喜欢\r\n[00:46.17]那时候我不懂这叫爱\r\n[00:51.69]\r\n[00:52.39]你喜欢 站在那窗台\r\n[00:58.82]你好久 都没再来\r\n[01:05.24]彩色的时间染上空白\r\n[01:12.42]是你流的泪晕开\r\n[01:16.58]\r\n[01:17.28]不要你离开\r\n[01:20.49]距离隔不开\r\n[01:23.66]思念变成海\r\n[01:26.42]在窗外进不来\r\n[01:30.08]原谅说太快\r\n[01:33.29]爱成了阻碍\r\n[01:36.45]手中的风筝放太快回不来\r\n[01:42.34]\r\n[01:43.04]不要你离开\r\n[01:46.08]回忆划不开\r\n[01:49.31]欠你的宠爱\r\n[01:52.07]我在等待重来\r\n[01:55.69]天空仍灿烂\r\n[01:58.89]它爱着大海\r\n[02:02.15]情歌被打败\r\n[02:05.38]爱已不存在\r\n[02:10.50]\r\n[02:34.88]你喜欢 站在那窗台\r\n[02:41.30]你好久 都没再来\r\n[02:47.62]彩色的时间染上空白\r\n[02:54.85]是你流的泪晕开\r\n[02:59.01]\r\n[02:59.71]不要你离开\r\n[03:02.88]距离隔不开\r\n[03:06.07]思念变成海\r\n[03:08.89]在窗外进不来\r\n[03:12.51]原谅说太快\r\n[03:15.70]爱成了阻碍\r\n[03:18.84]手中的风筝放太快回不来\r\n[03:24.49]\r\n[03:25.19]不要你离开\r\n[03:28.48]回忆划不开\r\n[03:31.66]欠你的宠爱\r\n[03:34.59]我在等待重来\r\n[03:38.01]天空仍灿烂\r\n[03:41.35]它爱着大海\r\n[03:44.48]情歌被打败\r\n[03:47.79]爱已不存在\r\n[04:01.74]~~End~~', 'music/df008e23-42e3-4bf5-b3ae-e04901cd1a91周杰伦-花海.mp3');

-- ----------------------------
-- Table structure for song_list
-- ----------------------------
DROP TABLE IF EXISTS `song_list`;
CREATE TABLE `song_list`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌单标题',
  `pic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌单图片',
  `introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '歌单简介',
  `style` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '歌单风格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '歌单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of song_list
-- ----------------------------
INSERT INTO `song_list` VALUES (1, '失恋日记 | 换不同的场景 但哪里都是你', 'images/songListPic/c978555a-412b-4e4d-8057-3d949e576de7slrj.png', '#在我最难过的那天夜里#\n\n是我一个人过的……\n\n所以到底是时间不对\n\n还是我不值得\n                                                    \n我不知道自己到底在执着什么\n但我知道我一直都在为难自己 ​​​\n\n也许要过去很久之后你才会恍然发觉\n曾经有一个人那样卑微地爱过你\n是你这一生里最珍贵的事\n\n不出意外的话 以后见不到的日子 要按年算了\n\nKIND_CL\n\n2021.04.15\n\n一般意义上所谓的“失恋”是指一个痴情人被其恋爱对象抛弃。失恋引起的主要情绪反应是痛苦与烦恼，大多数人能正确对待和处理这种恋爱受挫现象，愉快地走向新生活。然而也有一些人不能及时排除这种强烈情绪。导致心理失衡，性格反常。', '华语、治愈、流行');
INSERT INTO `song_list` VALUES (4, '有些歌，就是虐到骨子里却哭不出来', 'images/songListPic/f0cd0b6d-0b51-42fd-9535-94d3a10ef880gd2.jpg', ' 深爱过，却又错过之后，大概就会像我们这样，最初相见恨晚，最后不如不见。当我们重逢的时候，我只想把我们最美好的记忆留在心中，不能被物是人非破坏殆尽。\r\n\r\n如果我们没有再见该有多好，那么在我们的心中，就能一直保留着曾经的点点滴滴，虽然我们的结局并不美好，但是时间会让它唯美一些，就不会让我们都对如今的彼此感到陌生和失望了。', '华语、流行、伤感');
INSERT INTO `song_list` VALUES (7, '100首伤感情歌，深夜和你最难熬', 'images/songListPic/ae535152-44fe-4c93-997c-c58f47c44f7fls3.png', '一个人孤独的夜里，你是否会想起 情绪到了一定得程度，好像连周围得事物都看不清。 不知过了多久，我戴起耳机，和天上得星星一起沉睡在这无垠深夜里。慢慢的，脑海中出现了久违的你……', '流行、伤感、国语');
INSERT INTO `song_list` VALUES (8, '伤感碎片：爱情里面你我皆罪人', 'images/songListPic/0b19fa8a-d378-4b52-af86-917c7439839als4.png', '终于明白，原来自己从未很重要 只是过程中偶尔被ta需要 是不是觉得很可笑 永远不要高估自己的位置 因为很可能，你什么也不是……', '伤感、寂寞、国语');
INSERT INTO `song_list` VALUES (9, '90后青春｜回放MP3里的时代乐章', 'images/songListPic/143eac40-bfb1-41bb-aa79-e84c0f7028f4ls5.png', '突然想做个总结，关于90后从小到大所经历的流行音乐的变迁，也许是越长大越念旧，总觉得现在的歌曲，没有以前的音乐那么有韵味，当然，这只不过是我的一家之言，总之，还是感谢所有音乐的陪伴，有了你们，人生才更加完整~~~ ', '校园、国语、流行');
INSERT INTO `song_list` VALUES (10, '去吹海风吧，让它带走所有烦心事', 'images/songListPic/54bb4f18-e883-43c3-94a5-9ca5baa5b2aels6.png', '不管前方路有多苦，只要走的方向正确不管多么崎岖不平，都比站在原地更接近幸福。做有用的事，说勇敢的话，想美好的事，睡安稳的觉，把时间用在进步上，而不是抱怨上。每个人的故事里都有精彩温馨的片段，也有起起伏伏郁闷无趣的时候。你所要做的无非是用最大的勇气，过你最想要的生活。', '治愈、国语');
INSERT INTO `song_list` VALUES (11, '治愈 : 猫与你 / 我都想了解', 'images/songListPic/34e133d8-1ea1-4292-92e1-85427d883778ls7.png', '所有人都在用不同的方式离开” “包括我吗” “对，包括你” “如果不顺路了，那就祝你平安” 目 录  contents part1   失恋人士专用歌单  part2  收集歌曲来治愈你 希望进来听这张歌单的你能够被治愈 希望大家都能遇到那个不会失恋的人。', '国语、流行、治愈');
INSERT INTO `song_list` VALUES (12, '还记得你的梦想吗？别让你的梦只有想', 'images/songListPic/11bde6c8-8622-49aa-af1b-b418f01cf7b0ls8.png', '还记得你的梦想吗？别让你的梦只有想。\r\n\r\n努力是为了遇见更好的自己，为了以后能过更好的生活，为了不用在任何人面前感到自卑。\r\n\r\n因为很多梦未圆，因为现状的不甘，因为明天还会期待，我们都在维护我们当初那个小小的梦想，我们用人生最好的年华做抵押，去担保一个说出来都会被人嘲笑的梦想。关于梦想，我们总有说不完的话，道不尽的苦，只是，我们倔强。如果你还有梦，就该勇敢去追，冲吧，少年。', '华语、流行、学习');
INSERT INTO `song_list` VALUES (13, '破防情歌集 | 我想你也会流泪', 'images/songListPic/6cc642d6-1cfd-43eb-acee-340df68a48cels9.png', '对于世界，我永远是个陌生人，我不懂它的语言，它不懂我的沉默。我们交换的，只是一点轻蔑，如同相逢在镜中', '华语、流行、深夜');
INSERT INTO `song_list` VALUES (14, '后来你哭了，想安慰却忘了早已换了身份', 'images/songListPic/1872c410-a8b5-4a74-a95b-1d23618b5b8als10.jpg', '“你还好吗？”\n“挺好的啊，你呢？”\n“还好”\n“她........好吗”\n“她告诉我挺好的”\n\n其实每个人的心里都有一个前任\n后来再提起已经无关乎爱与不爱了\n也打心底接受了这段感情注定没结局的事实\n但却会永远记得那段过去与那个人\n\n因为我们都会记得曾经付出过真心也得到过别人真诚的喜欢\n我们曾拼命想要给这段感情加上一辈子的砝码，却要咬着牙接受所谓命运的安排\n我们哭喊着自己学会了如何去爱，自己懂得珍惜了\n却也要承认有些人不会一直站在原地等你长大\n\n人生的出场顺序真的很重要\n那个看过你单纯幼稚的人注定见不到你在恋爱里游刃有余的样子\n那个陪你酩酊大醉的人注定不能站在门口等你回家\n那个错过而离开的人，注定是用来怀念的\n\n那个曾经说非你不娶的人\n找到了他的人生伴侣\n那个曾爱着你浪漫的姑娘\n最后也得到了别人给的温暖\n\n我们都在不懂爱的年纪拼尽全力地爱过一个人\n再用上很久的时间\n学会如何去爱\n学会如何告别\n最后遇上一个对的人\n过着差不多的生活\n\n那句话说的对： \" 幸福从来都不是故事，不幸才是。 \"\n慢慢地你会发现\n很多人都不能和喜欢的人在一起\n有些人只适合遇见\n有些故事只适合珍藏\n\n我在深夜里唱着你爱听的歌\n但身旁再无依偎着的你\n\n后来\n你哭了\n我却不知道怎么安慰\n因为我知道\n已经换了身份\n\n总有一首，在诉说你的故事\n晚安\n\n封面新浪：聪明女人会穿衣', '华语、流行、伤感');

SET FOREIGN_KEY_CHECKS = 1;
