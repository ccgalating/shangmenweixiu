-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: onsiterepair
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `onsiterepair`
--

/*!40000 DROP DATABASE IF EXISTS `onsiterepair`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `onsiterepair` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `onsiterepair`;

--
-- Table structure for table `changyongdizhi`
--

DROP TABLE IF EXISTS `changyongdizhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `changyongdizhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `dizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='常用地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `changyongdizhi`
--

LOCK TABLES `changyongdizhi` WRITE;
/*!40000 ALTER TABLE `changyongdizhi` DISABLE KEYS */;
INSERT INTO `changyongdizhi` VALUES (1,'2026-02-20 10:58:48','006','地址1'),(2,'2026-02-20 10:58:48','003','地址2'),(3,'2026-02-20 10:58:48','008','地址3'),(4,'2026-02-20 10:58:48','001','地址4'),(5,'2026-02-20 10:58:48','007','地址5'),(6,'2026-02-20 10:58:48','005','地址6'),(7,'2026-02-20 10:58:48','004','地址7'),(8,'2026-02-20 10:58:48','002','地址8');
/*!40000 ALTER TABLE `changyongdizhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chatmessage`
--

DROP TABLE IF EXISTS `chatmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chatmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `isread` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chatmessage`
--

LOCK TABLES `chatmessage` WRITE;
/*!40000 ALTER TABLE `chatmessage` DISABLE KEYS */;
/*!40000 ALTER TABLE `chatmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(26,'fLoginBackgroundImg','',NULL,3),(27,'fRegisterBackgroudImg','',NULL,3),(28,'fTopLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussweixiuxiangmu`
--

DROP TABLE IF EXISTS `discussweixiuxiangmu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussweixiuxiangmu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `score` double DEFAULT NULL COMMENT '评分',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修项目评论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussweixiuxiangmu`
--

LOCK TABLES `discussweixiuxiangmu` WRITE;
/*!40000 ALTER TABLE `discussweixiuxiangmu` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussweixiuxiangmu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwujindu`
--

DROP TABLE IF EXISTS `fuwujindu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwujindu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `xinghao` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangmenshijian` datetime DEFAULT NULL COMMENT '上门时间',
  `guzhangxianxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '故障现象',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `weixiujindu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修进度',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务进度';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwujindu`
--

LOCK TABLES `fuwujindu` WRITE;
/*!40000 ALTER TABLE `fuwujindu` DISABLE KEYS */;
INSERT INTO `fuwujindu` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','F-20C3YC-X','松下','upload/fuwujindu_除湿机1.jpg,upload/fuwujindu_除湿机2.jpg,upload/fuwujindu_除湿机3.jpg','2023-01-03 08:12:45','此编辑框内已详情的内容，您可以直接对现有文字进行修改，无论是调整文字内容、更正表述还是增减文字数量都能实现；若需插入图片，只需点击上方工具栏的图片图标，选择本地文件或输入图片链接即可插入展示，所有操作完成后提交后系统会保存您的修改。​','105','王磊','已服务完成'),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','V12DetectSlim','戴森','upload/fuwujindu_吸尘器1.jpg,upload/fuwujindu_吸尘器2.jpg,upload/fuwujindu_吸尘器3.jpg','2022-04-08 16:27:50','此编辑框内的默认内容为可编辑状态，您可对文字进行修改，比如调整语句顺序、更换文字内容等；插入图片时，支持上传图片，上传后图片会直接在编辑框中展示，也能一键删除不需要的图片。','101','刘芳','已服务完成'),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','MB-FB40P501','美的','upload/fuwujindu_IH电饭煲1.jpg,upload/fuwujindu_IH电饭煲2.jpg,upload/fuwujindu_IH电饭煲3.jpg','2022-09-10 15:19:42','此处文本编辑框是内容详细的操作提示，您能轻松对框内文字进行修改，像更正错误文字、调整文字内容等都能实现；插入图片的话，点击工具栏上的图片按钮，选择要插入的图片，图片就会在编辑框中展示，支持随时再次编辑。','108','赵敏','已服务完成'),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','HU1329-W','艾美特','upload/fuwujindu_电暖器1.jpg,upload/fuwujindu_电暖器2.jpg,upload/fuwujindu_电暖器3.jpg','2022-02-15 14:36:18','您看到的编辑框内默认提示可作为创作起点，支持对现有内容进行全面修改，包括删除冗余文字、替换表述方式等；插入图片时，既可以从本地上传，也能粘贴网络图片地址，图片插入后会直接在文本中展示，完成后点击空白处即可保存设置。​','104','李静','已服务完成'),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','HDY22LS','美的','upload/fuwujindu_取暖器1.jpg,upload/fuwujindu_取暖器2.jpg,upload/fuwujindu_取暖器3.jpg','2024-09-02 15:47:31','编辑框中展示的默认内容仅为示例，您可任意修改其中的文字表述，比如更换词语、调整语句顺序等；当需要插入图片时，点击编辑框上方的 “插入图片” 按钮，上传图片后即可直接在编辑框中展示。','106','赵芳','已服务完成'),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','KFR-35GW/(35592)FNhAa-B1','格力','upload/fuwujindu_变频壁挂空调1.jpg,upload/fuwujindu_变频壁挂空调2.jpg,upload/fuwujindu_变频壁挂空调3.jpg','2025-03-14 08:45:12','此处文本编辑框是内容详细的操作提示，您可对文字进行各类修改，比如调整语句先后顺序、更换文字内容等；插入图片时，支持同时上传多张图片，上传完成后图片会直接在编辑框中展示，不需要的图片可以一键删除。','107','王明','已服务完成'),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','G70F20CN1L-DG(B0)','格兰仕','upload/fuwujindu_微波炉1.jpg,upload/fuwujindu_微波炉2.jpg,upload/fuwujindu_微波炉3.jpg','2025-08-23 13:41:26','此处文本编辑框是内容详细的操作提示，您可以对现有文字进行修改，包括删除多余文字、替换不合适的表述等；插入图片时，既可以从本地选择图片上传，图片插入后会直接展示在编辑框中，完成操作后点击空白区域即可保存。','103','张伟','已服务完成'),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','DJ12B-P65','苏泊尔','upload/fuwujindu_豆浆机1.jpg,upload/fuwujindu_豆浆机2.jpg,upload/fuwujindu_豆浆机3.jpg','2024-05-29 11:32:57','此处文本编辑框是内容详细的操作，您可以对框内现有的文字进行任意修改，无论是修改具体内容、调整语句逻辑还是增删文字都没问题；若要插入图片，点击上方工具栏的图片标识，选择本地图片文件，就能将图片插入并展示出来，所有操作都进行保存。​','102','赵伟','已服务完成');
/*!40000 ALTER TABLE `fuwujindu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuzhixing`
--

DROP TABLE IF EXISTS `fuwuzhixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuzhixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `xinghao` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `guzhangyuanyin` longtext COLLATE utf8mb4_unicode_ci COMMENT '故障原因',
  `weixiufangan` longtext COLLATE utf8mb4_unicode_ci COMMENT '维修方案',
  `genghuanpeijian` longtext COLLATE utf8mb4_unicode_ci COMMENT '更换配件',
  `xianchangzhaopian` longtext COLLATE utf8mb4_unicode_ci COMMENT '现场照片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务执行';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuzhixing`
--

LOCK TABLES `fuwuzhixing` WRITE;
/*!40000 ALTER TABLE `fuwuzhixing` DISABLE KEYS */;
INSERT INTO `fuwuzhixing` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','F-20C3YC-X','松下','2023-01-03 08:12:45','105','王磊','故障原因1','维修方案1','更换配件1','upload/fuwuzhixing_除湿机1.jpg,upload/fuwuzhixing_除湿机2.jpg,upload/fuwuzhixing_除湿机3.jpg'),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','V12DetectSlim','戴森','2022-04-08 16:27:50','101','刘芳','故障原因2','维修方案2','更换配件2','upload/fuwuzhixing_吸尘器1.jpg,upload/fuwuzhixing_吸尘器2.jpg,upload/fuwuzhixing_吸尘器3.jpg'),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','MB-FB40P501','美的','2022-09-10 15:19:42','108','赵敏','故障原因3','维修方案3','更换配件3','upload/fuwuzhixing_IH电饭煲1.jpg,upload/fuwuzhixing_IH电饭煲2.jpg,upload/fuwuzhixing_IH电饭煲3.jpg'),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','HU1329-W','艾美特','2022-02-15 14:36:18','104','李静','故障原因4','维修方案4','更换配件4','upload/fuwuzhixing_电暖器1.jpg,upload/fuwuzhixing_电暖器2.jpg,upload/fuwuzhixing_电暖器3.jpg'),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','HDY22LS','美的','2024-09-02 15:47:31','106','赵芳','故障原因5','维修方案5','更换配件5','upload/fuwuzhixing_取暖器1.jpg,upload/fuwuzhixing_取暖器2.jpg,upload/fuwuzhixing_取暖器3.jpg'),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','KFR-35GW/(35592)FNhAa-B1','格力','2025-03-14 08:45:12','107','王明','故障原因6','维修方案6','更换配件6','upload/fuwuzhixing_变频壁挂空调1.jpg,upload/fuwuzhixing_变频壁挂空调2.jpg,upload/fuwuzhixing_变频壁挂空调3.jpg'),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','G70F20CN1L-DG(B0)','格兰仕','2025-08-23 13:41:26','103','张伟','故障原因7','维修方案7','更换配件7','upload/fuwuzhixing_微波炉1.jpg,upload/fuwuzhixing_微波炉2.jpg,upload/fuwuzhixing_微波炉3.jpg'),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','DJ12B-P65','苏泊尔','2024-05-29 11:32:57','102','赵伟','故障原因8','维修方案8','更换配件8','upload/fuwuzhixing_豆浆机1.jpg,upload/fuwuzhixing_豆浆机2.jpg,upload/fuwuzhixing_豆浆机3.jpg');
/*!40000 ALTER TABLE `fuwuzhixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guzhangleixing`
--

DROP TABLE IF EXISTS `guzhangleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guzhangleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `guzhangleixing` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '故障类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `guzhangleixing` (`guzhangleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='故障类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guzhangleixing`
--

LOCK TABLES `guzhangleixing` WRITE;
/*!40000 ALTER TABLE `guzhangleixing` DISABLE KEYS */;
INSERT INTO `guzhangleixing` VALUES (1,'2026-02-20 10:58:48','照明故障'),(2,'2026-02-20 10:58:48','游乐设施故障'),(3,'2026-02-20 10:58:48','冲水故障'),(4,'2026-02-20 10:58:48','灌溉故障'),(5,'2026-02-20 10:58:48','结构故障'),(6,'2026-02-20 10:58:48','充电故障'),(7,'2026-02-20 10:58:48','启动故障'),(8,'2026-02-20 10:58:48','电梯故障');
/*!40000 ALTER TABLE `guzhangleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2026-02-20 10:58:48','趁着年轻，输得起，看得开，去经历','我在大学一年级那一年，毫无悬念地把自己吃成了一个胖子。不是那种巨大的胖子，而是介于正规的肥胖和臃肿之间的尴尬体型，比标准体型重了15斤。于是，我的整个大学生活变成了电影《蝴蝶效应》系列，那只蝴蝶重达15斤','upload/news_picture1.jpg','<p>我在大学一年级那一年，毫无悬念地把自己吃成了一个胖子。不是那种巨大的胖子，而是介于正规的肥胖和臃肿之间的尴尬体型，比标准体型重了15斤。于是，我的整个大学生活变成了电影《蝴蝶效应》系列，那只蝴蝶重达15斤。</p><p>  首先，我皈依了减肥。我可以整整一天滴水不进，然后第二天中午，一个小时之内连续去三个食堂吃午饭，每次都是两荤一素、一两米饭加一瓶大可乐，像是一个人孢子分裂出了三个暴食症患者。其次，因为要么饿得百爪挠心，要么撑得寝食难安，我变成了一个昼夜颠倒的人，再加上觉得自己邋遢难看，不愿见人，便逃掉了很多课。其三，逃课的空虚让我花了大量时间网购，击败了全国90%以上的电商消费者，和快递员结下了深厚的友谊。我买的大多数是衣服，衣服又穿不进，羞愤难当，继续皈依减肥。总之，那是我非常不快乐的几年。因为难以接受自己，所以蜷缩着，拒绝他人。</p><p>    我很久之后才知道，人用来自憎的大脑边缘系统，在童年时就已经形成。可是，用来开导自己、原谅自己、使自己变得强大的智慧，却往往在我们本该成熟的年纪依然不具备。每一世代的年轻人都是脆弱的、敏感的、容易受他人影响的。而对于正年轻的一代来说，这个挑战异乎寻常的艰难。</p><p> 电影《楚门的世界》中提出了一个假设以及相应的解答:当一个人活在所有人的窥探之下，他应该怎么办?答案是:他逃走，获得自由。然而，如果所有人活在所有人的窥探之下，那又该如何逃避?这不是假设，而是正在悄然发生的现实。我们无时无刻不在朋友圈、微博、贴吧、个人主页上展现自己的生活，同时，也在同样的平台上窥探他人的生活。我们无时无刻不在评估他人，同时，也在接受他人的评估。“个性张扬”只是狐假虎威的外衣，为的是掩饰自卑与自恋此起彼伏、相爱相杀的脆弱。我们羡慕嫉妒他人，也努力把自己的生活修饰得让他人羡慕嫉妒。我们对他人的意见过于敏感，无法忍受不被“点赞”的人生。</p><p>  社交网络的核心在于“社交”，社交的动力，是出于人们无法忍受孤独;人们之所以无法忍受孤独，是因为人们无法拷问自己。可是，总有一天，我们要站在镜子前，发现我们并不是自己创造出来的那个有趣、可爱、有吸引力、有能力的人。那么，你还喜欢镜子里的自己吗?或者，镜子里的你还喜欢自己吗?这个世界是否称赞你、羡慕你、爱你，在某种程度上是个不断膨胀的谎言。关键的问题在于，你是否对自己足够诚实，并且接受诚实之后的不完美。</p><p>   失去的痛苦、被拒绝的痛苦、被伤害的痛苦、分别的痛苦，它们如此显眼地横在前行的路上，让人想逃遁到那个充满着“赞”的虚幻世界里。然而，我们是人，走在一条从摇篮到坟墓的路上，年轻在途中，衰老在途中。必须和真实的世界发生联系，而不是兀自为尚未发生的事情恐惧;必须和真实的人发生各种关系，而不是如一座座只能遥远眺望的孤岛。</p><p>那些杀不死我们的，它们有时并不会让我们更加强大，而只是成为一段诗意或自嘲的记忆。趁着年轻，输得起，看得开，去经历。那些杀不死我们的，它们在混沌而无序的未来里，并不能成为我们手中的武器，却为我们的存活，增加了反抗脆弱与敏感的韧性。</p>','发布人1','upload/news_headportrait1.jpg'),(2,'2026-02-20 10:58:48','大学就该抓住青春，用汗水实现梦想','大学之青春，人生之春，人生之王，人生之华也，宝贵的时光我们理当去珍惜。然而，当我们在青春布满藤墓的围墙上缓慢的攀行时;依旧游离在青春摇摆不定的尾巴上时;奋力想抓却抓不住，用力一扯，却又是散落一地的音符时;我们是否该回头思考了。零零碎碎的记忆，偶尔会闪过寂寞的长空，飘然在无际的苍穹，仅仅留下几颗闪烁的残星让我们自己深思，青春易逝，好比东逝的水—去不复还','upload/news_picture2.jpg','<p>  大学之青春，人生之春，人生之王，人生之华也，宝贵的时光我们理当去珍惜。然而，当我们在青春布满藤墓的围墙上缓慢的攀行时;依旧游离在青春摇摆不定的尾巴上时;奋力想抓却抓不住，用力一扯，却又是散落一地的音符时;我们是否该回头思考了。零零碎碎的记忆，偶尔会闪过寂寞的长空，飘然在无际的苍穹，仅仅留下几颗闪烁的残星让我们自己深思，青春易逝，好比东逝的水—去不复还。</p><p>  青春是属于我们的，是人生最最美好的时光。我们应该好好把握住现在象牙塔的点点滴滴。大学对于我们来说很重要，这里充满了好奇、机遇和挑战。当我懵懵懂懂的走过了两年才突然发现原来大学是这样的，每个人有不同的选择，有不同的理想，也有不同的人生。但是无论怎样都是一个博学的过程，学做人，学知识，学生活..…...春是疯狂的，是充满激情的，是奋斗的，最重要的是我们要坚定我们的梦想，为了梦想付出一切，为了梦想坚持到底，这才是真正的青春。青春的梦想就是黑夜里的灯塔在我们迷茫时给予我们方向，就是力量的源泉在我们身陷逆境时给予我们最大的动力，就是爱的港湾在我们屡次失败时给予我们受伤的心灵以安慰。因此无论何时何地，都不能忘却心里坚守的那份沉甸甸的梦想。</p><p>   青春的梦想很简单，可能是梦想成为学习的佼佼者让GPA无限趋于4.0，可能是梦想成为学生工作的杰出者当上主席为自己的从政事业奠定基础，也可能是梦想成为运动场上的超级明星拥有大量的球迷粉丝，也可能是梦想成为职场达人，面试无压力，就业有保障...….或许你觉得这些都算不上梦想，其实梦想并不分大小和轻重，不能说只有中国梦才算是梦想，梦想就是这样每个人有不同的定位，但都是值得去追逐的，去为之奋斗的。()拥有了梦想，就有了坚定的信念，海风再大海浪再大，也无法扼杀我们追逐胜利的信念。信念给我们坚持的勇气，勇气赐我们昂扬的斗志，斗志带我们摆脱厄运;拥有了梦想，就能化压力为动力，梦想会时刻在鞭策我们，鼓励我们，让我们审视自己，发现不足，奋力补救，让自己保持不懈的前进动力;拥有了梦想，我们就不会在迷茫的路上更加迷茫，我们就能在青春之歌复杂的五线谱中听到动人的旋律。</p><p>   我们是大学生，是祖国的未来，是民族复兴的脊梁，面对如此重任，怎么能不胸怀大志，坚定梦想，在青春的道路上奋斗。“恰同学少年，风华正茂，书生意气，挥斥方道。”青春是黄金时段，我们要以梦想为方向，扬帆起航，努力拼搏，给我们即将失去的青春以最好的结局。人因梦想而伟大，让我们一起奏响青春的梦想之歌，为各自的梦想努力进发吧!</p>','发布人2','upload/news_headportrait2.jpg'),(3,'2026-02-20 10:58:48','留退路就没有出路','公元前一世纪，凯撒大帝率领他的军队抵达了英格兰，他决心要赢得这场战争，不管遇到什么情况都不会退却。为了让士兵们明白自己必胜的决心和信心，也为了断绝士兵们逃跑退缩的念头，凯撒命令士兵将运载他们的所有船只都烧毁。这使得军队的士气受到了莫大的鼓舞。后来他们获胜了','upload/news_picture3.jpg','<p>  公元前一世纪，凯撒大帝率领他的军队抵达了英格兰，他决心要赢得这场战争，不管遇到什么情况都不会退却。为了让士兵们明白自己必胜的决心和信心，也为了断绝士兵们逃跑退缩的念头，凯撒命令士兵将运载他们的所有船只都烧毁。这使得军队的士气受到了莫大的鼓舞。后来他们获胜了。</p><p>  很多人在处理重要问题的时候，总是喜欢把这些问题暂且搁置在一边，等以后再做。他们没有决定的勇气和魄力，总是在着手做事的时候想给自己留一条后路，以免没有出路。对于他们来说，退路就是出路。但是，事实证明，这样是不会有任何成就的。</p><p>背水一战、破釜沉舟的军队往往能获得胜利。同样，一个做事不留退路、一心向前的人，不管遇到什么困难和障碍，他都不会后退，因为他没有路可以退。而那些人在为自己准备退路的同时就是在后退，他们立志不坚，把精力和时间投入到退缩的准备上，这种人绝不会获得成功。</p><p>  一个人能否成功，关键在于他意志力的强弱。意志坚强的人不管遇到什么困难和障碍，都会百折不挠，想方设法地克服;意志薄弱的人一遇到麻烦，甚至在挫折还没有到来之前，他们就开始庸人自扰，彷徨失措，把精力都放在如何规避问题上，放在为自己铺设后路上。当困难一个接一个来时，他们就一步接一步后退，最后他们终将无路可退。</p><p>现实生活中，到处都充斥着这样的青年，他们富有上进心，希望有一番成就和作为，但是他们意志薄弱，没有必胜的决心，不敢破釜沉舟;他们始终左摇右摆，没有坚定的信念，一遇到挫折和困难，马上就缩回了进取的手和脚。这样的人，这样的心态，最后遭受失败也不足为奇。</p><p>   不给自己留后路，让自己没有回旋的余地，方能竭尽全力，锐意进取，就算遇到千万困难，也不会退缩，因为回头也没有路了，不如不顾一切地前进，还能找到一线希望。有了这样一种“拼命”和“豁出去”了的信念，才能彻彻底底地消除心中的恐惧、犹豫、胆怯。当一个人不给自己任何退路的时候，他就什么都不怕了，勇气、信心、热忱等从心底油然而生，到最后自然能“置之死地而后生”。</p><p>    面对严峻的问题和重要环节，周全而细致地考虑问题的各个方面也是应该的，但是过多地权衡，前怕狼后怕虎，一会儿这样一会儿那样，最终却还是原样，可以肯定地说，你不会有任何进展，甚至还会变得—塌糊涂。</p><p>出路和退路不是同义词，而是反义词，留退路就没有出路，因此，你应该只找出路，不留退路。大学生励志青春文章:培养积极的思维模式。</p>','发布人3','upload/news_headportrait3.jpg'),(4,'2026-02-20 10:58:48','在大学给自己定个目标','最近和几名大一的学生聊天，几名同学认为身边的人普遍都很迷茫，不知道该干什么，业余时间要么是对着电脑、要么是抱着手机刷微博。我问道:“为什么不找点事情做做，制定一个计划，哪怕是锻炼身体也好?4年也可以把身体锻炼得结实些。”当然，我也清楚，我的这些建议对他们来说，未必能有多大用。许多学生因为意志不坚定，没有老师的监督、逼迫，根本就无法做到','upload/news_picture4.jpg','<p>  最近和几名大一的学生聊天，几名同学认为身边的人普遍都很迷茫，不知道该干什么，业余时间要么是对着电脑、要么是抱着手机刷微博。我问道:“为什么不找点事情做做，制定一个计划，哪怕是锻炼身体也好?4年也可以把身体锻炼得结实些。”当然，我也清楚，我的这些建议对他们来说，未必能有多大用。许多学生因为意志不坚定，没有老师的监督、逼迫，根本就无法做到。</p><p>   这让我想到前段时间蹿红网络的“悔过励志帖”——《同学，我大四了》，作者回首自己的大学4年，他感叹投入精力“充其量不过40%”︰每天上网时间少则4个小时，多则10个小时;考试永远是画画重点，在高呼“60分万岁”中与奖学金无缘。作者借自己求职受挫，写帖子以警醒后来人，不要等毕业时再后悔，就业难不仅仅是大学、社会的问题，也是自身的问题。</p><p>  也许，这样的大学生不是一个两个，而是一个群体。然而，我总是怀疑这样的励志帖，甚至教师在课堂上苦口婆心地劝说，能对现实中的大学和大学生起到多大的影响和作用，很多时候恐怕只有“三分钟热度”的效应。毕竟，现实的窘境不是一天积累起来的，从小学到高中，学生们的学习都是被动地接受应试，隐藏着功利性的目的，也许从没有为主动学习感到过快乐，而在高中时代，有的教师甚至打出这样的励志宣言:等你考上大学，你就可以想干什么干什么了..…..乎，高中时代的目标是很清晰的，就是为了考上大学，而在一些高中生的眼里，大学甚至就好比是天堂，进了大学的门就可以放轻松了。</p><p> 此前，有很多声音都认为大学越来越像培训机构，功利性学习正在整个大学蔓延，考证热、过早地职业化都是大学功利性学习最好的表现形式。在这种批判的声音中，“培训机构”总有被贬低的意味，难与大学之学术思想殿堂的高雅相媲美。但是，在这种批判的背后，还有一个现实问题被遮蔽，那就是很多大学生对自己的学习、对大学生活没有任何目标。</p><p>暨南大学舆情研究中心曾就“当代广州大学生生活与思想现状”作过详细的问卷调查，其中，接受调查的广州高校在读本科生共有191份有效样本，就“读大学的原因”、“大学第一印象”、“专业选择首要因素”等问题制作问卷调查并进行分析。结果显示，在未来规划方面，73.3%的同学表示只有粗略的想法，并无非常明确的目标。</p><p>  如果说功利化的学习毕竟还有一个前进的目标，至少能体现出一种为了目标而奋斗的精神和奔头，而没有任何目标，漫无目的地混日子则更可怕，它体现的是一种虚无、意义的缺失。说实话，没有引导学生树立明确的奋斗目标、进而指引学生为之努力的大学，学生很难找到努力的方向，也找不到努力的意义，这还不如“培训机构”来得实在、来得有效用，至少，培训机构的目标很清晰，它能够给学生们一个实实在在看得见的效果，而没有任何目标、浑浑噩噩的大学生活，也许只会给很多学生带来悔过。</p><p>无论如何，混日子的大学生活是不可取的。一方面，高校应该在新生入学的时候，作好目标和方向的引导，甚至贯穿大学4年的学习过程;另一方面，还在迷途的大学生，应尽早为自己找个前进的方向，作好自我规划，对自己的未来和前途负责。</p>','发布人4','upload/news_headportrait4.jpg'),(5,'2026-02-20 10:58:48','做个真正的学生','最坚强的人，是以宽容的态度面对自己缺点的人，而懦弱的人，则不敢面对自己的缺点，最终自暴自弃，葬送自己。只要有进取心，我们都能从失败的领域中，发现到达成功的途径;只要有自信心，我们身上的每一个缺陷，也都可以成为与众不同的优点','upload/news_picture5.jpg','<p>  最坚强的人，是以宽容的态度面对自己缺点的人，而懦弱的人，则不敢面对自己的缺点，最终自暴自弃，葬送自己。只要有进取心，我们都能从失败的领域中，发现到达成功的途径;只要有自信心，我们身上的每一个缺陷，也都可以成为与众不同的优点。</p><p>曾经有人特地赶赴日本，向三宅一生服装设计大师请教如何设计出独具一格的服装款式。三宅一生大师提出两个很有意思的观点:一是，设计的衣服，其实都是没有全部完成的，其余的创作空间，则是留给穿衣服的人去完成的;二是，选择布料时，会请厂商提供纺织、印染失败的布料，从这些“残次”的作品中寻找泉涌般的创作灵感，设计出最具独创性的作品。</p><p>这样一来，顾客才能穿出自己的风格，并使得同一件衣服，在不同的人身上，能有不同的效果。而且，以这样的概念设计出来的衣服，也不容易失败。正是因为这两个观点，三宅一生所设计的服装总是独一无二地能够引领世界潮流。</p><p>  在艺术家的眼中，任何事物都是创作的最好材料，不管是枯木还是残破的布料，对他们而言，都是最具生命力的事物，在他们手中都能画腐朽为神奇。</p><p>朽木也能精雕，更何况我们自己。那些看起来弯曲、盘旋、似乎毫无用处的木料，往往最终能成为艺术品的原材料，因为这种不同，才特别珍贵。花点心思，身上的缺点也能变成独特的优点，就像艺术家们一般，顺着曲折的木头，创造出与众不同、完美无缺的惊世杰作。</p><p>励志文章3:一生学习，成就一生无知的人并不是没有学问的人，而是不明了自己的人。当一个有学问的人信赖书本、知识和权威，借着它们而了解自己，那么他便是愚蠢的。了解是由自我认识而来，而自我认识乃是一个人明白他自己的整个心理过程。因此，教育的真正意义是自我了解，因为整个生活是汇聚于我们每个人的身心的最高“机密”。</p><p>   目前我们所谓的教育，只是由书本聚集见闻、知识，这是任何懂得阅读的人都办得到的。这种教育提供了一条巧妙的逃避自我之途，如同其他所有的逃避方式一样，它无可避免地制造出有增无减的苦难。冲突和混乱是由于我们和他人、事物、概念之间差错的关系而产生，除非我们了解此项关系而改变它，否则，知识的学习和堆砌，各种技能的获取，都只会将我们导向更深的混乱和毁灭。</p><p> 我们将子女送入学校，学习一些技能，并希望借此来带动整个家庭的长久繁荣，至少在家长们年老的时候有养老保险，有稳定的照顾。我们对孩子最急切的渴望，就是将他塑造成一个能在一个领域中出类拔萃之人，希望给予他一个安全的经济地位。物质的获得有时候并不难，然而，技术的训练能使我们了解自己吗?</p><p>虽然，懂得念书写字、学习土木工程或其他某种职业，是必需的，然而技术能给予我们了解生活的能力吗?技术，无疑是次要的;如果技术是我们惟一奋力以求的东西，那么我们就摒弃了生活中最主要的东西了。</p><p>    生活，是痛苦、喜悦、美、丑、爱等多种感受的综合，一旦我们将它整体地加以了解，那么这项了解在各方面都会创出它应有的技术。不过，相反的说法就不是真的了∶技术永远无法产生创造性的了解。</p><p>如果过分强调技术，我们便毁灭了人。磨练技能和效率，然而对生活却不了解，对思想、欲望的行踪不能领悟，只会使我们变得日益残暴无情，以致于触发战争，危害了我们肉体上的安全。由于我们的教育过重于单单培养技术，已经制造出许多科学家、数学家、造桥工程师、征服太空的人，但这些人了解生活的整体过程吗?一个专家能把生活本身完整地体验感受表达出来吗?或者他真的体验到生活了吗?有时候，当他不是专家时，反而更能直指生活的本质。一颗能够给予人辉煌一生的企图心，首先应当是一颗敏感的善良的热情的心，让我们对周围的一切保持孩童一样旺盛的好奇心。我们应当渴望了解新奇的事物，渴望探索未知的领域。只有在这种理念的支配下，我们才能不断地、孜孜以求地、乐此不疲地提升自己的认知和理解能力，改善自我，从而更接近成功的巅峰。</p>','发布人5','upload/news_headportrait5.jpg'),(6,'2026-02-20 10:58:48','远大的目标是成功的磁石','上天对每个老实人都是公平的，每个人每一天都是二十四个小时，每个人的所有时间都是一生;同时上天对每个老实人又是不公平的，给每一个人的时间不都是二十四个小时，给每一个人的所有时间不都是一生。这之间的区别就在于有无远大目标','upload/news_picture6.jpg','<p>  上天对每个老实人都是公平的，每个人每一天都是二十四个小时，每个人的所有时间都是一生;同时上天对每个老实人又是不公平的，给每一个人的时间不都是二十四个小时，给每一个人的所有时间不都是一生。这之间的区别就在于有无远大目标。</p><p>    有大目标的人，生活永远是积极的，他们会朝着自己的目标不断前进;没有大目标的老实人浑浑噩噩，不思进取，最后被生活淘汰。</p><p> 从前有个叫阿巴格的人生活在内蒙古草原上。有一次，年少的阿巴格和爸爸在草原上迷了路，阿巴格又累又怕，到最后快走不动了。爸爸就从兜里掏出五枚硬币，把一枚硬币埋在草地里，把其余四枚放在阿巴格的手上，说:“人生有五枚金币，童年、少年、青年、中年、老年各有一枚，你现在才用了一枚，就是埋在草地里的那一枚，你不能把五枚都扔在草原里，你要一点点地用，每一次都用出不同来，这样才不枉人生一世。今天我们一定要走出草原，你将来也一定要走出草原。世界很大，人活着，就要多走些地方，多看看，不要让你的金币没有用就扔掉。”在父亲的鼓励下，阿巴格走出了草原。长大后，阿巴格离开了家乡，成了一名十分优秀的船长。</p><p>  目标是与一个人的愿望相联系的，是对未来的一种设想，它往往和目前的行动不直接联系。但目标又不能脱离现实的生活，现实生活中的某些现象如果符合了个人的需要，与个人的世界观一致，这些现实的因素就会以个人目标的形式表现出来。目标总是对现实生活的重新加工，舍弃其中某些成分，又对某些因素给予强调的过程，但它必须以对客观规律的认识为基础，符合客观规律。</p><p> 能实现自己目标的老实人，对他个人而言，他是一个成功者，也是个幸福者。目标是成功的必要条件，虽然仅仅拥有目标，你不一定能取得成功;但是如果没有目标，成功对你而言就无从谈起。</p><p>远大的美好目标能吸引人努力为实现它而奋斗不止。</p>','发布人6','upload/news_headportrait6.jpg'),(7,'2026-02-20 10:58:48','做一个最好的自己','自信是成功的前提，你拥有自信，就拥有成功的一半机会。相信自己是最棒的就一定会成就一定的事业。拥有自信的人之所以会心想事成、走向成功，是因为他们都有着巨大无比的潜能等着去开发;消极失败的心态之所以会使人怯弱无能、走向失败，是因为它使人放弃潜能的开发，让潜能在那里沉睡、白白浪费','upload/news_picture7.jpg','<p>自信是成功的前提，你拥有自信，就拥有成功的一半机会。相信自己是最棒的就一定会成就一定的事业。拥有自信的人之所以会心想事成、走向成功，是因为他们都有着巨大无比的潜能等着去开发;消极失败的心态之所以会使人怯弱无能、走向失败，是因为它使人放弃潜能的开发，让潜能在那里沉睡、白白浪费。</p><p>我们大家都知道的人大脑拥有140亿个脑细胞，但我们思维意识只利用了脑细胞的很少部分，如能将更多的脑细胞从睡眠中激活出来，人的思维意识将更加强大。如果我们都能充满自信，就能创造人间奇迹，亦能创造一个最好的自己。</p><p> 一个人相信自己是什么，就会是什么。一个人心里怎样想，就会成为怎样的人。这从心里学上讲是有一定的道理的。我们每一个人心里都有一幅心里蓝图，或是一幅自画像，有人称它为运作结果。如果你想象的是做最好的你，那么你就会在你内心的荧光屏上看到一个踌躇满志、不断进取、勇于开拓创新的自我。同时还会经常收到我做的很好，我以后还会做的更好之类的信息，这样你注定会成为一个最好的你。美国哲学家爱默生说:“人的一生正如他一天中所想的那样，你怎么想，怎么期待，就有怎样的人生。”美国有名的钢铁大王安德鲁·卡耐基就是一个充分发挥自己创造机会的楷模。他12岁时由英格兰移居美国，先是在一家纺织厂做工人，当时他的目标是“做全厂最出色的工人。”因为他经常这样想，以这样做，最终他实现了他的目标。后来命运有安排他当邮递员，他想的是怎样成为“全美最杰出的邮递员。”结果他的这一目标也实现了。他的一生总是根据自己所处的环境和地位塑造最佳的自己，他的座右铭就是“相信自己是最棒的。“</p><p>做一个最好的自己，不一定非要当什么“家”，也不一定非要出什么“名”，更不要与别人比高低、比大小。就像人的手指，有大有小，有长有短，他们各有所长，各有所短，你能说拇指比食指好吗?决定最好的你，既不是你拥有的物质财富的多少，也不是你身份的贵贱，关键是看你是否拥有实现自己理想的强烈愿望的程度，看你身上的潜力能否充分发挥。人们熟知的一些英雄模范，就是在平凡的工作岗位上充分发挥人的创新能力，做好自己身边的每一件小事，创造了做好的自己。</p><p>“塑造一个最好的自己”，这个目标人人都可以实现。你只意识到自己是大自然的一分子，坚信自己拥有“无限的能力”与“无限的可能”，这种坚定的信心能帮助你创造和谐的心理、生理韵律，建立起自己理想的自我形象，体现自己人格行为应该具有的魅力。</p>','发布人7','upload/news_headportrait7.jpg'),(8,'2026-02-20 10:58:48','有了梦想就不会感到疲惫','一段时间以前，一位在港的大陆学生，因为学业的压力、前途的渺茫等诸多原因，选择了自杀。在讨论和反思的潮流中，有一位毕业生在校内网匿名发表了自己的故事。他说，自己当年在学校也曾经面临绝境，一文不名。他选择了做“乞丐学生”，坚持着念完了课程。回忆的一些情节让我印象深刻，比如，平时偷偷住电梯间，蓬头垢面如乞丐;实在很饿，学校举办餐会的时候默默进场埋头大吃','upload/news_picture8.jpg','<p>  一段时间以前，一位在港的大陆学生，因为学业的压力、前途的渺茫等诸多原因，选择了自杀。在讨论和反思的潮流中，有一位毕业生在校内网匿名发表了自己的故事。他说，自己当年在学校也曾经面临绝境，一文不名。他选择了做“乞丐学生”，坚持着念完了课程。回忆的一些情节让我印象深刻，比如，平时偷偷住电梯间，蓬头垢面如乞丐;实在很饿，学校举办餐会的时候默默进场埋头大吃。</p><p>“峣峣者易折，皎皎者易污。”能够从内地高校到香港读书的学子，都是一些很优秀的年轻人。不知道曾经高居象牙塔的书生，怎样狠下心，咬牙面对那一个天渊般的落差，以及旁人的目光和议论。</p><p>  说到这里，很像一个《读者》式的励志故事。但是这种励志故事从来就不缺乏感动人的力量，因为虽然光明的尾巴不是人人都能够拥有，但是人人都有梦想，面对实现过程中的困难，其奋斗或者说挣扎，却常常和平凡如你我的人们相遇。</p><p>    《当幸福来敲门/The Pursuit of Happyness》就是这样偶然被看到，又感动了我的电影。黑人克里斯是一名普普通通的医疗器械推销员，妻子忍受不了经济上的压力离开了他，留下5岁的儿子克里斯托夫和他相依为命。克里斯银行账户里只剩下21块钱，因为没钱付房租，他和儿子被撵出了公寓。费尽周折，克里斯赢得了在一家着名股票投资公司实习的机会，但是实习期间没有薪水，而且最终只有一人可以成功进入公司。</p><p>    学妹曾经告诉我一个故事，让我每次想到都觉得莫名恐怖。她说，她硕士毕业去广东求职，一个中学要招几个老师，结果南来北往的硕士博士挤了快有一个礼堂。可想而知，竞争有多么残酷。看来，中外求职者都面临着同样的挑战。但是克里斯和许多“80后”的大学毕业生不同，他更加坚韧:为了节省时间，上班时候不喝水，以避免上厕所。以疯狂的速度给客户打电话，打完一个，直接按挂机键就拨下一个电话。白天，克里斯忍受着一次又一次被拒绝的失望，带着微笑在公司和客户之间穿梭。回家，则要带着儿子穿过污秽的街道，忍受房东的咆哮。</p><p>    终于，交不起房租的父子俩流落街头。克里斯和儿子在午夜地铁里相对无言，儿子不能理解为什么不能回家住，爸爸却开始玩游戏:“我们通过时光机，到达古代了!”儿子立刻兴奋地配合起来，环顾左右。父子俩在“恐龙”的追杀下，逃到了一个“山洞”里，“山洞”是什么呢，其实是一间男厕所。克里斯搂着熟睡的儿子，坐靠在厕所的墙面。午夜的灯光很惨白，这个消瘦的、营养不良的父亲，默默地流下了泪水。</p><p>    父子俩依旧为了幸福到来而努力。他们开始住收容所，面对有限的床位，这个奔跑起来像猎豹一样的人，有时候得把草原上的爆发力运用到打架上面来。儿子在简陋的收容所床上睡着了，父亲还在埋头修理推销的医疗器械，或者翻那本厚厚的笔试全书。</p><p>   钱包磨损得厉害，而且，太瘪了，每张钱都很熟悉。老板要借5块钱，犹豫再三，摩挚着纸币，最终还是把钱送了出去。卖血。鲜血在塑料袋里面渗开，那是一个男人所能奉献的最后。拿着卖血的钱，克里斯仍然去买电子元件。一点点的希望，都要去坚持。</p><p>对于父母，最心酸的事儿是什么呢?就是子女的一点可怜的愿望得不到满足。克里斯托夫的惟一的玩偶“美国英雄”，在一次挤车的过程中掉到了地上。5岁的男孩悲伤欲绝，克里斯坚硬的表情下，读出的是面对困难的凶狠和惨痛。但是，无论多么深切的无望，都没有摧毁父子间的亲情与他们的信念，他们相信幸福总会落到自己的身上。“你是个好爸爸”，克里斯托夫跟着爸爸四处流浪，可是孩子的心灵，衡量的砝码和天使是—样的。</p><p>  克里斯最终成为了投资公司的员工，看似冷漠的白人老板们，此时显出他们的些微温情。他忍住了泪水，颤抖着拿起自己的物品，走入了茫茫人海。在熙熙攘攘的人群中间，克里斯举起手，为自己鼓掌，那无声的，一下下重重的掌声，是在为自己喝彩。其实，克里斯托夫的“美国英雄”并没有失落。</p><p>  这是一个非常典型的“美国梦”:一个人通过自己的努力，可以实现自己的梦想，幸福，会来敲门。很多人往往会关注对于梦想的树立，而往往忽略过程的艰辛。特别是，当面对一个看似无望的现实的时候，有多少人会坚持，多少人会放弃呢?生活总是在不断地修正，并且提醒我们，顺应大潮的人总是较有可能抵达成功的彼岸。可是，确实是有些人，愿意逆流而上。我相信，这是导演对于逆行者的一点鼓励。</p><p>那个香港的匿名毕业生后来博士毕业，找到了一份不错的工作，有了漂亮的妻子和可爱的孩子。这个强人在帖子里说，有什么坚持不下来的呢?只要有梦想</p>','发布人8','upload/news_headportrait8.jpg');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pingjiafankui`
--

DROP TABLE IF EXISTS `pingjiafankui`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pingjiafankui` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `zongfeiyong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '总费用',
  `pingjiashijian` datetime DEFAULT NULL COMMENT '评价时间',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `fuwutaidu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '服务态度',
  `jishushuiping` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '技术水平',
  `shixiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时效',
  `pingjia` longtext COLLATE utf8mb4_unicode_ci COMMENT '评价',
  `xianchangzhaopian` longtext COLLATE utf8mb4_unicode_ci COMMENT '现场照片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评价反馈';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pingjiafankui`
--

LOCK TABLES `pingjiafankui` WRITE;
/*!40000 ALTER TABLE `pingjiafankui` DISABLE KEYS */;
INSERT INTO `pingjiafankui` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','总费用1','2023-01-03 08:12:45','105','王磊','★★★★★','★★★★★','★★★★★','评价1','upload/pingjiafankui_除湿机1.jpg,upload/pingjiafankui_除湿机2.jpg,upload/pingjiafankui_除湿机3.jpg'),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','总费用2','2022-04-08 16:27:50','101','刘芳','★★★★★','★★★★★','★★★★★','评价2','upload/pingjiafankui_吸尘器1.jpg,upload/pingjiafankui_吸尘器2.jpg,upload/pingjiafankui_吸尘器3.jpg'),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','总费用3','2022-09-10 15:19:42','108','赵敏','★★★★★','★★★★★','★★★★★','评价3','upload/pingjiafankui_IH电饭煲1.jpg,upload/pingjiafankui_IH电饭煲2.jpg,upload/pingjiafankui_IH电饭煲3.jpg'),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','总费用4','2022-02-15 14:36:18','104','李静','★★★★★','★★★★★','★★★★★','评价4','upload/pingjiafankui_电暖器1.jpg,upload/pingjiafankui_电暖器2.jpg,upload/pingjiafankui_电暖器3.jpg'),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','总费用5','2024-09-02 15:47:31','106','赵芳','★★★★★','★★★★★','★★★★★','评价5','upload/pingjiafankui_取暖器1.jpg,upload/pingjiafankui_取暖器2.jpg,upload/pingjiafankui_取暖器3.jpg'),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','总费用6','2025-03-14 08:45:12','107','王明','★★★★★','★★★★★','★★★★★','评价6','upload/pingjiafankui_变频壁挂空调1.jpg,upload/pingjiafankui_变频壁挂空调2.jpg,upload/pingjiafankui_变频壁挂空调3.jpg'),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','总费用7','2025-08-23 13:41:26','103','张伟','★★★★★','★★★★★','★★★★★','评价7','upload/pingjiafankui_微波炉1.jpg,upload/pingjiafankui_微波炉2.jpg,upload/pingjiafankui_微波炉3.jpg'),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','总费用8','2024-05-29 11:32:57','102','赵伟','★★★★★','★★★★★','★★★★★','评价8','upload/pingjiafankui_豆浆机1.jpg,upload/pingjiafankui_豆浆机2.jpg,upload/pingjiafankui_豆浆机3.jpg');
/*!40000 ALTER TABLE `pingjiafankui` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quxiaodingdan`
--

DROP TABLE IF EXISTS `quxiaodingdan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quxiaodingdan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `xinghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangchuantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '上传图片',
  `quxiaoshijian` datetime DEFAULT NULL COMMENT '取消时间',
  `quxiaoyuanyin` longtext COLLATE utf8mb4_unicode_ci COMMENT '取消原因',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='取消订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quxiaodingdan`
--

LOCK TABLES `quxiaodingdan` WRITE;
/*!40000 ALTER TABLE `quxiaodingdan` DISABLE KEYS */;
INSERT INTO `quxiaodingdan` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','F-20C3YC-X','松下','upload/quxiaodingdan_除湿机1.jpg,upload/quxiaodingdan_除湿机2.jpg,upload/quxiaodingdan_除湿机3.jpg','2026-02-20 18:58:48','取消原因1'),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','V12DetectSlim','戴森','upload/quxiaodingdan_吸尘器1.jpg,upload/quxiaodingdan_吸尘器2.jpg,upload/quxiaodingdan_吸尘器3.jpg','2026-02-20 18:58:48','取消原因2'),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','MB-FB40P501','美的','upload/quxiaodingdan_IH电饭煲1.jpg,upload/quxiaodingdan_IH电饭煲2.jpg,upload/quxiaodingdan_IH电饭煲3.jpg','2026-02-20 18:58:48','取消原因3'),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','HU1329-W','艾美特','upload/quxiaodingdan_电暖器1.jpg,upload/quxiaodingdan_电暖器2.jpg,upload/quxiaodingdan_电暖器3.jpg','2026-02-20 18:58:48','取消原因4'),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','HDY22LS','美的','upload/quxiaodingdan_取暖器1.jpg,upload/quxiaodingdan_取暖器2.jpg,upload/quxiaodingdan_取暖器3.jpg','2026-02-20 18:58:48','取消原因5'),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','KFR-35GW/(35592)FNhAa-B1','格力','upload/quxiaodingdan_变频壁挂空调1.jpg,upload/quxiaodingdan_变频壁挂空调2.jpg,upload/quxiaodingdan_变频壁挂空调3.jpg','2026-02-20 18:58:48','取消原因6'),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','G70F20CN1L-DG(B0)','格兰仕','upload/quxiaodingdan_微波炉1.jpg,upload/quxiaodingdan_微波炉2.jpg,upload/quxiaodingdan_微波炉3.jpg','2026-02-20 18:58:48','取消原因7'),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','DJ12B-P65','苏泊尔','upload/quxiaodingdan_豆浆机1.jpg,upload/quxiaodingdan_豆浆机2.jpg,upload/quxiaodingdan_豆浆机3.jpg','2026-02-20 18:58:48','取消原因8');
/*!40000 ALTER TABLE `quxiaodingdan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tixianshenqing`
--

DROP TABLE IF EXISTS `tixianshenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tixianshenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `zongfeiyong` double DEFAULT NULL COMMENT '提现费用',
  `tixianshijian` datetime DEFAULT NULL COMMENT '提现时间',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='提现申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tixianshenqing`
--

LOCK TABLES `tixianshenqing` WRITE;
/*!40000 ALTER TABLE `tixianshenqing` DISABLE KEYS */;
INSERT INTO `tixianshenqing` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','2023-01-03 08:12:45','105','王磊',1,'2026-02-20 18:58:48',1,1),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','2022-04-08 16:27:50','101','刘芳',2,'2026-02-20 18:58:48',2,2),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','2022-09-10 15:19:42','108','赵敏',3,'2026-02-20 18:58:48',3,3),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','2022-02-15 14:36:18','104','李静',4,'2026-02-20 18:58:48',4,4),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','2024-09-02 15:47:31','106','赵芳',5,'2026-02-20 18:58:48',5,5),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','2025-03-14 08:45:12','107','王明',6,'2026-02-20 18:58:48',6,6),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','2025-08-23 13:41:26','103','张伟',7,'2026-02-20 18:58:48',7,7),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','2024-05-29 11:32:57','102','赵伟',8,'2026-02-20 18:58:48',8,8);
/*!40000 ALTER TABLE `tixianshenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(255) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','b742yhcy55udllvp5kvejl5skfb6oysa','2026-02-20 11:49:48','2026-02-20 12:49:49');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-02-20 10:58:49','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiudingdan`
--

DROP TABLE IF EXISTS `weixiudingdan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiudingdan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `fenpeizhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分配状态',
  `xinghao` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `dizhi` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `shipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '视频',
  `guzhangxianxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '故障现象',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `weixiudanhao` (`weixiudanhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiudingdan`
--

LOCK TABLES `weixiudingdan` WRITE;
/*!40000 ALTER TABLE `weixiudingdan` DISABLE KEYS */;
INSERT INTO `weixiudingdan` VALUES (1,'2026-02-20 10:58:48','1111111111','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','已分配','F-20C3YC-X','松下','upload/weixiudingdan_除湿机1.jpg,upload/weixiudingdan_除湿机2.jpg,upload/weixiudingdan_除湿机3.jpg','2023-01-03 08:12:45','地址1','','此编辑框内已详情的内容，您可以直接对现有文字进行修改，无论是调整文字内容、更正表述还是增减文字数量都能实现；若需插入图片，只需点击上方工具栏的图片图标，选择本地文件或输入图片链接即可插入展示，所有操作完成后提交后系统会保存您的修改。​','是',''),(2,'2026-02-20 10:58:48','2222222222','003','林书豪','15178901234','数码维修','数码类','吸尘器','已分配','V12DetectSlim','戴森','upload/weixiudingdan_吸尘器1.jpg,upload/weixiudingdan_吸尘器2.jpg,upload/weixiudingdan_吸尘器3.jpg','2022-04-08 16:27:50','地址2','','此编辑框内的默认内容为可编辑状态，您可对文字进行修改，比如调整语句顺序、更换文字内容等；插入图片时，支持上传图片，上传后图片会直接在编辑框中展示，也能一键删除不需要的图片。','是',''),(3,'2026-02-20 10:58:48','3333333333','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','已分配','MB-FB40P501','美的','upload/weixiudingdan_IH电饭煲1.jpg,upload/weixiudingdan_IH电饭煲2.jpg,upload/weixiudingdan_IH电饭煲3.jpg','2022-09-10 15:19:42','地址3','','此处文本编辑框是内容详细的操作提示，您能轻松对框内文字进行修改，像更正错误文字、调整文字内容等都能实现；插入图片的话，点击工具栏上的图片按钮，选择要插入的图片，图片就会在编辑框中展示，支持随时再次编辑。','是',''),(4,'2026-02-20 10:58:48','4444444444','001','孙伟','15012345678','热水器维修','家电类','电暖器','已分配','HU1329-W','艾美特','upload/weixiudingdan_电暖器1.jpg,upload/weixiudingdan_电暖器2.jpg,upload/weixiudingdan_电暖器3.jpg','2022-02-15 14:36:18','地址4','','您看到的编辑框内默认提示可作为创作起点，支持对现有内容进行全面修改，包括删除冗余文字、替换表述方式等；插入图片时，既可以从本地上传，也能粘贴网络图片地址，图片插入后会直接在文本中展示，完成后点击空白处即可保存设置。​','是',''),(5,'2026-02-20 10:58:48','5555555555','007','黄磊','13023456789','汽车维修','汽车类','取暖器','已分配','HDY22LS','美的','upload/weixiudingdan_取暖器1.jpg,upload/weixiudingdan_取暖器2.jpg,upload/weixiudingdan_取暖器3.jpg','2024-09-02 15:47:31','地址5','','编辑框中展示的默认内容仅为示例，您可任意修改其中的文字表述，比如更换词语、调整语句顺序等；当需要插入图片时，点击编辑框上方的 “插入图片” 按钮，上传图片后即可直接在编辑框中展示。','是',''),(6,'2026-02-20 10:58:48','6666666666','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','已分配','KFR-35GW/(35592)FNhAa-B1','格力','upload/weixiudingdan_变频壁挂空调1.jpg,upload/weixiudingdan_变频壁挂空调2.jpg,upload/weixiudingdan_变频壁挂空调3.jpg','2025-03-14 08:45:12','地址6','','此处文本编辑框是内容详细的操作提示，您可对文字进行各类修改，比如调整语句先后顺序、更换文字内容等；插入图片时，支持同时上传多张图片，上传完成后图片会直接在编辑框中展示，不需要的图片可以一键删除。','是',''),(7,'2026-02-20 10:58:48','7777777777','004','高雪','13012345678','水电维修','水电类','微波炉','已分配','G70F20CN1L-DG(B0)','格兰仕','upload/weixiudingdan_微波炉1.jpg,upload/weixiudingdan_微波炉2.jpg,upload/weixiudingdan_微波炉3.jpg','2025-08-23 13:41:26','地址7','','此处文本编辑框是内容详细的操作提示，您可以对现有文字进行修改，包括删除多余文字、替换不合适的表述等；插入图片时，既可以从本地选择图片上传，图片插入后会直接展示在编辑框中，完成操作后点击空白区域即可保存。','是',''),(8,'2026-02-20 10:58:48','8888888888','002','李思远','13890123456','电脑维修','电脑类','豆浆机','已分配','DJ12B-P65','苏泊尔','upload/weixiudingdan_豆浆机1.jpg,upload/weixiudingdan_豆浆机2.jpg,upload/weixiudingdan_豆浆机3.jpg','2024-05-29 11:32:57','地址8','','此处文本编辑框是内容详细的操作，您可以对框内现有的文字进行任意修改，无论是修改具体内容、调整语句逻辑还是增删文字都没问题；若要插入图片，点击上方工具栏的图片标识，选择本地图片文件，就能将图片插入并展示出来，所有操作都进行保存。​','是','');
/*!40000 ALTER TABLE `weixiudingdan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiufeiyong`
--

DROP TABLE IF EXISTS `weixiufeiyong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiufeiyong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `xinghao` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `weixiufeiyong` double DEFAULT NULL COMMENT '维修费用',
  `peijianfeiyong` double DEFAULT NULL COMMENT '配件费用',
  `fuwufei` double DEFAULT NULL COMMENT '服务费',
  `jiajifei` double DEFAULT NULL COMMENT '加急费',
  `zongfeiyong` double DEFAULT NULL COMMENT '总费用',
  `genghuanpeijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更换配件',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修费用';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiufeiyong`
--

LOCK TABLES `weixiufeiyong` WRITE;
/*!40000 ALTER TABLE `weixiufeiyong` DISABLE KEYS */;
INSERT INTO `weixiufeiyong` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','F-20C3YC-X','松下','upload/weixiufeiyong_除湿机1.jpg,upload/weixiufeiyong_除湿机2.jpg,upload/weixiufeiyong_除湿机3.jpg','2023-01-03 08:12:45','105','王磊',215,1,1,1,1,'更换配件1',1,1,'已支付'),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','V12DetectSlim','戴森','upload/weixiufeiyong_吸尘器1.jpg,upload/weixiufeiyong_吸尘器2.jpg,upload/weixiufeiyong_吸尘器3.jpg','2022-04-08 16:27:50','101','刘芳',428,2,2,2,2,'更换配件2',2,2,'已支付'),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','MB-FB40P501','美的','upload/weixiufeiyong_IH电饭煲1.jpg,upload/weixiufeiyong_IH电饭煲2.jpg,upload/weixiufeiyong_IH电饭煲3.jpg','2022-09-10 15:19:42','108','赵敏',198,3,3,3,3,'更换配件3',3,3,'已支付'),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','HU1329-W','艾美特','upload/weixiufeiyong_电暖器1.jpg,upload/weixiufeiyong_电暖器2.jpg,upload/weixiufeiyong_电暖器3.jpg','2022-02-15 14:36:18','104','李静',243,4,4,4,4,'更换配件4',4,4,'已支付'),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','HDY22LS','美的','upload/weixiufeiyong_取暖器1.jpg,upload/weixiufeiyong_取暖器2.jpg,upload/weixiufeiyong_取暖器3.jpg','2024-09-02 15:47:31','106','赵芳',307,5,5,5,5,'更换配件5',5,5,'已支付'),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','KFR-35GW/(35592)FNhAa-B1','格力','upload/weixiufeiyong_变频壁挂空调1.jpg,upload/weixiufeiyong_变频壁挂空调2.jpg,upload/weixiufeiyong_变频壁挂空调3.jpg','2025-03-14 08:45:12','107','王明',292,6,6,6,6,'更换配件6',6,6,'已支付'),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','G70F20CN1L-DG(B0)','格兰仕','upload/weixiufeiyong_微波炉1.jpg,upload/weixiufeiyong_微波炉2.jpg,upload/weixiufeiyong_微波炉3.jpg','2025-08-23 13:41:26','103','张伟',394,7,766,7,1174,'更换配件7',7,7,'已支付'),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','DJ12B-P65','苏泊尔','upload/weixiufeiyong_豆浆机1.jpg,upload/weixiufeiyong_豆浆机2.jpg,upload/weixiufeiyong_豆浆机3.jpg','2024-05-29 11:32:57','102','赵伟',189,8,8,8,8,'更换配件8',8,8,'已支付');
/*!40000 ALTER TABLE `weixiufeiyong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiufenpei`
--

DROP TABLE IF EXISTS `weixiufenpei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiufenpei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `jiedanzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接单状态',
  `xinghao` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `dizhi` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `shipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '视频',
  `guzhangxianxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '故障现象',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修分配';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiufenpei`
--

LOCK TABLES `weixiufenpei` WRITE;
/*!40000 ALTER TABLE `weixiufenpei` DISABLE KEYS */;
INSERT INTO `weixiufenpei` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','已接单','F-20C3YC-X','松下','upload/weixiufenpei_除湿机1.jpg,upload/weixiufenpei_除湿机2.jpg,upload/weixiufenpei_除湿机3.jpg','2023-01-03 08:12:45','地址1','','此编辑框内已详情的内容，您可以直接对现有文字进行修改，无论是调整文字内容、更正表述还是增减文字数量都能实现；若需插入图片，只需点击上方工具栏的图片图标，选择本地文件或输入图片链接即可插入展示，所有操作完成后提交后系统会保存您的修改。​','105','王磊','是',''),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','已接单','V12DetectSlim','戴森','upload/weixiufenpei_吸尘器1.jpg,upload/weixiufenpei_吸尘器2.jpg,upload/weixiufenpei_吸尘器3.jpg','2022-04-08 16:27:50','地址2','','此编辑框内的默认内容为可编辑状态，您可对文字进行修改，比如调整语句顺序、更换文字内容等；插入图片时，支持上传图片，上传后图片会直接在编辑框中展示，也能一键删除不需要的图片。','101','刘芳','是',''),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','已接单','MB-FB40P501','美的','upload/weixiufenpei_IH电饭煲1.jpg,upload/weixiufenpei_IH电饭煲2.jpg,upload/weixiufenpei_IH电饭煲3.jpg','2022-09-10 15:19:42','地址3','','此处文本编辑框是内容详细的操作提示，您能轻松对框内文字进行修改，像更正错误文字、调整文字内容等都能实现；插入图片的话，点击工具栏上的图片按钮，选择要插入的图片，图片就会在编辑框中展示，支持随时再次编辑。','108','赵敏','是',''),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','已接单','HU1329-W','艾美特','upload/weixiufenpei_电暖器1.jpg,upload/weixiufenpei_电暖器2.jpg,upload/weixiufenpei_电暖器3.jpg','2022-02-15 14:36:18','地址4','','您看到的编辑框内默认提示可作为创作起点，支持对现有内容进行全面修改，包括删除冗余文字、替换表述方式等；插入图片时，既可以从本地上传，也能粘贴网络图片地址，图片插入后会直接在文本中展示，完成后点击空白处即可保存设置。​','104','李静','是',''),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','已接单','HDY22LS','美的','upload/weixiufenpei_取暖器1.jpg,upload/weixiufenpei_取暖器2.jpg,upload/weixiufenpei_取暖器3.jpg','2024-09-02 15:47:31','地址5','','编辑框中展示的默认内容仅为示例，您可任意修改其中的文字表述，比如更换词语、调整语句顺序等；当需要插入图片时，点击编辑框上方的 “插入图片” 按钮，上传图片后即可直接在编辑框中展示。','106','赵芳','是',''),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','已接单','KFR-35GW/(35592)FNhAa-B1','格力','upload/weixiufenpei_变频壁挂空调1.jpg,upload/weixiufenpei_变频壁挂空调2.jpg,upload/weixiufenpei_变频壁挂空调3.jpg','2025-03-14 08:45:12','地址6','','此处文本编辑框是内容详细的操作提示，您可对文字进行各类修改，比如调整语句先后顺序、更换文字内容等；插入图片时，支持同时上传多张图片，上传完成后图片会直接在编辑框中展示，不需要的图片可以一键删除。','107','王明','是',''),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','已接单','G70F20CN1L-DG(B0)','格兰仕','upload/weixiufenpei_微波炉1.jpg,upload/weixiufenpei_微波炉2.jpg,upload/weixiufenpei_微波炉3.jpg','2025-08-23 13:41:26','地址7','','此处文本编辑框是内容详细的操作提示，您可以对现有文字进行修改，包括删除多余文字、替换不合适的表述等；插入图片时，既可以从本地选择图片上传，图片插入后会直接展示在编辑框中，完成操作后点击空白区域即可保存。','103','张伟','是',''),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','已接单','DJ12B-P65','苏泊尔','upload/weixiufenpei_豆浆机1.jpg,upload/weixiufenpei_豆浆机2.jpg,upload/weixiufenpei_豆浆机3.jpg','2024-05-29 11:32:57','地址8','','此处文本编辑框是内容详细的操作，您可以对框内现有的文字进行任意修改，无论是修改具体内容、调整语句逻辑还是增删文字都没问题；若要插入图片，点击上方工具栏的图片标识，选择本地图片文件，就能将图片插入并展示出来，所有操作都进行保存。​','102','赵伟','是','');
/*!40000 ALTER TABLE `weixiufenpei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiujiedan`
--

DROP TABLE IF EXISTS `weixiujiedan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiujiedan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiudanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修单号',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `weixiuxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修项目',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `shebeimingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `xinghao` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `jiedanshijian` datetime DEFAULT NULL COMMENT '接单时间',
  `guzhangxianxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '故障现象',
  `weixiugonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修师傅',
  `fuwuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '服务状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修接单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiujiedan`
--

LOCK TABLES `weixiujiedan` WRITE;
/*!40000 ALTER TABLE `weixiujiedan` DISABLE KEYS */;
INSERT INTO `weixiujiedan` VALUES (1,'2026-02-20 10:58:48','维修单号1','006','黄晓彤','15212345678','自行车维修','交通类','除湿机','F-20C3YC-X','松下','upload/weixiujiedan_除湿机1.jpg,upload/weixiujiedan_除湿机2.jpg,upload/weixiujiedan_除湿机3.jpg','2023-01-03 08:12:45','此编辑框内已详情的内容，您可以直接对现有文字进行修改，无论是调整文字内容、更正表述还是增减文字数量都能实现；若需插入图片，只需点击上方工具栏的图片图标，选择本地文件或输入图片链接即可插入展示，所有操作完成后提交后系统会保存您的修改。​','105','王磊','已上门'),(2,'2026-02-20 10:58:48','维修单号2','003','林书豪','15178901234','数码维修','数码类','吸尘器','V12DetectSlim','戴森','upload/weixiujiedan_吸尘器1.jpg,upload/weixiujiedan_吸尘器2.jpg,upload/weixiujiedan_吸尘器3.jpg','2022-04-08 16:27:50','此编辑框内的默认内容为可编辑状态，您可对文字进行修改，比如调整语句顺序、更换文字内容等；插入图片时，支持上传图片，上传后图片会直接在编辑框中展示，也能一键删除不需要的图片。','101','刘芳','已上门'),(3,'2026-02-20 10:58:48','维修单号3','008','杨洁','15065432109','家电维修','家电类','IH电饭煲','MB-FB40P501','美的','upload/weixiujiedan_IH电饭煲1.jpg,upload/weixiujiedan_IH电饭煲2.jpg,upload/weixiujiedan_IH电饭煲3.jpg','2022-09-10 15:19:42','此处文本编辑框是内容详细的操作提示，您能轻松对框内文字进行修改，像更正错误文字、调整文字内容等都能实现；插入图片的话，点击工具栏上的图片按钮，选择要插入的图片，图片就会在编辑框中展示，支持随时再次编辑。','108','赵敏','已上门'),(4,'2026-02-20 10:58:48','维修单号4','001','孙伟','15012345678','热水器维修','家电类','电暖器','HU1329-W','艾美特','upload/weixiujiedan_电暖器1.jpg,upload/weixiujiedan_电暖器2.jpg,upload/weixiujiedan_电暖器3.jpg','2022-02-15 14:36:18','您看到的编辑框内默认提示可作为创作起点，支持对现有内容进行全面修改，包括删除冗余文字、替换表述方式等；插入图片时，既可以从本地上传，也能粘贴网络图片地址，图片插入后会直接在文本中展示，完成后点击空白处即可保存设置。​','104','李静','已上门'),(5,'2026-02-20 10:58:48','维修单号5','007','黄磊','13023456789','汽车维修','汽车类','取暖器','HDY22LS','美的','upload/weixiujiedan_取暖器1.jpg,upload/weixiujiedan_取暖器2.jpg,upload/weixiujiedan_取暖器3.jpg','2024-09-02 15:47:31','编辑框中展示的默认内容仅为示例，您可任意修改其中的文字表述，比如更换词语、调整语句顺序等；当需要插入图片时，点击编辑框上方的 “插入图片” 按钮，上传图片后即可直接在编辑框中展示。','106','赵芳','已上门'),(6,'2026-02-20 10:58:48','维修单号6','005','林小雨','15267890123','家具维修','家具类','变频壁挂空调','KFR-35GW/(35592)FNhAa-B1','格力','upload/weixiujiedan_变频壁挂空调1.jpg,upload/weixiujiedan_变频壁挂空调2.jpg,upload/weixiujiedan_变频壁挂空调3.jpg','2025-03-14 08:45:12','此处文本编辑框是内容详细的操作提示，您可对文字进行各类修改，比如调整语句先后顺序、更换文字内容等；插入图片时，支持同时上传多张图片，上传完成后图片会直接在编辑框中展示，不需要的图片可以一键删除。','107','王明','已上门'),(7,'2026-02-20 10:58:48','维修单号7','004','高雪','13012345678','水电维修','水电类','微波炉','G70F20CN1L-DG(B0)','格兰仕','upload/weixiujiedan_微波炉1.jpg,upload/weixiujiedan_微波炉2.jpg,upload/weixiujiedan_微波炉3.jpg','2025-08-23 13:41:26','此处文本编辑框是内容详细的操作提示，您可以对现有文字进行修改，包括删除多余文字、替换不合适的表述等；插入图片时，既可以从本地选择图片上传，图片插入后会直接展示在编辑框中，完成操作后点击空白区域即可保存。','103','张伟','已上门'),(8,'2026-02-20 10:58:48','维修单号8','002','李思远','13890123456','电脑维修','电脑类','豆浆机','DJ12B-P65','苏泊尔','upload/weixiujiedan_豆浆机1.jpg,upload/weixiujiedan_豆浆机2.jpg,upload/weixiujiedan_豆浆机3.jpg','2024-05-29 11:32:57','此处文本编辑框是内容详细的操作，您可以对框内现有的文字进行任意修改，无论是修改具体内容、调整语句逻辑还是增删文字都没问题；若要插入图片，点击上方工具栏的图片标识，选择本地图片文件，就能将图片插入并展示出来，所有操作都进行保存。​','102','赵伟','已上门');
/*!40000 ALTER TABLE `weixiujiedan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiuleixing`
--

DROP TABLE IF EXISTS `weixiuleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiuleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiuleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `weixiuleixing` (`weixiuleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiuleixing`
--

LOCK TABLES `weixiuleixing` WRITE;
/*!40000 ALTER TABLE `weixiuleixing` DISABLE KEYS */;
INSERT INTO `weixiuleixing` VALUES (1,'2026-02-20 10:58:48','交通类'),(2,'2026-02-20 10:58:48','数码类'),(3,'2026-02-20 10:58:48','家电类'),(4,'2026-02-20 10:58:48','汽车类'),(5,'2026-02-20 10:58:48','家具类'),(6,'2026-02-20 10:58:48','水电类'),(7,'2026-02-20 10:58:48','电脑类'),(8,'2026-02-20 10:58:48','维修类型8');
/*!40000 ALTER TABLE `weixiuleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiushifu`
--

DROP TABLE IF EXISTS `weixiushifu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiushifu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiugonghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修工号',
  `weixiuxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修姓名',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密码',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `shoujihao` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `jiatingzhuzhi` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家庭住址',
  `zongfeiyong` double DEFAULT NULL COMMENT '账户余额',
  `jinengbiaoqian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '技能标签',
  `zigezhengshu` longtext COLLATE utf8mb4_unicode_ci COMMENT '资格证书',
  `jiankangzhengming` longtext COLLATE utf8mb4_unicode_ci COMMENT '健康证明',
  `gongzuojingyan` longtext COLLATE utf8mb4_unicode_ci COMMENT '工作经验',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `pquestion` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保问题',
  `panswer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保答案',
  `status` int(11) DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `weixiugonghao` (`weixiugonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修师傅';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiushifu`
--

LOCK TABLES `weixiushifu` WRITE;
/*!40000 ALTER TABLE `weixiushifu` DISABLE KEYS */;
INSERT INTO `weixiushifu` VALUES (21,'2026-02-20 10:58:48','105','王磊','e10adc3949ba59abbe56e057f20f883e','女','15212345678','upload/weixiushifu_touxiang1.jpg','上海市浦东新区张江高科技园区科苑路88号',1,'技能标签1','upload/weixiushifu_zigezhengshu1.jpg','','工作经验1','是','','密保问题1','密保答案1',0),(22,'2026-02-20 10:58:48','101','刘芳','e10adc3949ba59abbe56e057f20f883e','男','15178901234','upload/weixiushifu_touxiang2.jpg','北京市朝阳区建国路88号',2,'技能标签2','upload/weixiushifu_zigezhengshu2.jpg','','工作经验2','是','','密保问题2','密保答案2',0),(23,'2026-02-20 10:58:48','108','赵敏','e10adc3949ba59abbe56e057f20f883e','女','15065432109','upload/weixiushifu_touxiang3.jpg','湖北省武汉市江汉区解放大道690号',3,'技能标签3','upload/weixiushifu_zigezhengshu3.jpg','','工作经验3','是','','密保问题3','密保答案3',0),(24,'2026-02-20 10:58:48','104','李静','e10adc3949ba59abbe56e057f20f883e','女','15012345678','upload/weixiushifu_touxiang4.jpg','四川省成都市锦江区红星路35号',4,'技能标签4','upload/weixiushifu_zigezhengshu4.jpg','','工作经验4','是','','密保问题4','密保答案4',0),(25,'2026-02-20 10:58:48','106','赵芳','e10adc3949ba59abbe56e057f20f883e','男','13023456789','upload/weixiushifu_touxiang5.jpg','江西省南昌市东湖区八一大道357号',5,'技能标签5','upload/weixiushifu_zigezhengshu5.jpg','','工作经验5','是','','密保问题5','密保答案5',0),(26,'2026-02-20 10:58:48','107','王明','e10adc3949ba59abbe56e057f20f883e','男','15267890123','upload/weixiushifu_touxiang6.jpg','河南省郑州市金水区花园路122号',6,'技能标签6','upload/weixiushifu_zigezhengshu6.jpg','','工作经验6','是','','密保问题6','密保答案6',0),(27,'2026-02-20 10:58:48','103','张伟','e10adc3949ba59abbe56e057f20f883e','女','13012345678','upload/weixiushifu_touxiang7.jpg','福建省福州市鼓楼区东街口1号',7,'技能标签7','upload/weixiushifu_zigezhengshu7.jpg','','工作经验7','是','','密保问题7','密保答案7',0),(28,'2026-02-20 10:58:48','102','赵伟','e10adc3949ba59abbe56e057f20f883e','女','13890123456','upload/weixiushifu_touxiang8.jpg','安徽省合肥市庐阳区长江中路98号',8,'技能标签8','upload/weixiushifu_zigezhengshu8.jpg','','工作经验8','是','','密保问题8','密保答案8',0);
/*!40000 ALTER TABLE `weixiushifu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiuxiangmu`
--

DROP TABLE IF EXISTS `weixiuxiangmu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiuxiangmu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weixiuxiangmu` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '维修项目',
  `xiangmutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '项目图片',
  `weixiuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维修类型',
  `cankaojiage` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参考价格',
  `xiangmuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '项目内容',
  `pingjunwanchengshizhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '平均完成时长',
  `fuwufanwei` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务范围',
  `zhuyishixiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '注意事项',
  `xiangmujieshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '项目介绍',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `totalscore` double DEFAULT '0' COMMENT '评分',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修项目';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiuxiangmu`
--

LOCK TABLES `weixiuxiangmu` WRITE;
/*!40000 ALTER TABLE `weixiuxiangmu` DISABLE KEYS */;
INSERT INTO `weixiuxiangmu` VALUES (1,'2026-02-20 10:58:48','自行车维修','upload/weixiuxiangmu_自行车维修1.jpg,upload/weixiuxiangmu_自行车维修2.jpg,upload/weixiuxiangmu_自行车维修3.jpg','交通类','150','调整自行车刹车','25分钟','调整自行车刹车','提前预约','零件紧固',1,1,0,0,1),(2,'2026-02-20 10:58:48','数码维修','upload/weixiuxiangmu_数码维修1.jpg,upload/weixiuxiangmu_数码维修2.jpg,upload/weixiuxiangmu_数码维修3.jpg','数码类','191','更换手机屏幕','30分钟','更换手机屏幕','备份数据','原厂配件',2,2,0,0,2),(3,'2026-02-20 10:58:48','家电维修','upload/weixiuxiangmu_家电维修1.jpg,upload/weixiuxiangmu_家电维修2.jpg,upload/weixiuxiangmu_家电维修3.jpg','家电类','182','专业维修冰箱故障','2小时','专业维修冰箱故障','提前断电','更换部件',3,3,0,0,3),(4,'2026-02-20 10:58:48','热水器维修','upload/weixiuxiangmu_热水器维修1.jpg,upload/weixiuxiangmu_热水器维修2.jpg,upload/weixiuxiangmu_热水器维修3.jpg','家电类','115','更换热水器加热管','1.5小时','更换热水器加热管','关闭燃气','温度调试',4,4,0,0,4),(5,'2026-02-20 10:58:48','汽车维修','upload/weixiuxiangmu_汽车维修1.jpg,upload/weixiuxiangmu_汽车维修2.jpg,upload/weixiuxiangmu_汽车维修3.jpg','汽车类','163','紧急更换轮胎','40分钟','紧急更换轮胎','安全停车','动平衡检测',5,5,0,0,5),(6,'2026-02-20 10:58:48','家具维修','upload/weixiuxiangmu_家具维修1.jpg,upload/weixiuxiangmu_家具维修2.jpg,upload/weixiuxiangmu_家具维修3.jpg','家具类','127','加固松动桌椅','1小时','加固松动桌椅','清空物品','五金更换',6,6,0,0,6),(7,'2026-02-20 10:58:48','水电维修','upload/weixiuxiangmu_水电维修1.jpg,upload/weixiuxiangmu_水电维修2.jpg,upload/weixiuxiangmu_水电维修3.jpg','水电类','142','解决水管漏水问题','1.5小时','解决水管漏水问题','关闭水源','管道修补',7,7,0,0,7),(8,'2026-02-20 10:58:48','电脑维修','upload/weixiuxiangmu_电脑维修1.jpg,upload/weixiuxiangmu_电脑维修2.jpg,upload/weixiuxiangmu_电脑维修3.jpg','电脑类','98','重装操作系统','1小时','重装操作系统','备份文件','软件安装',8,8,0,0,8);
/*!40000 ALTER TABLE `weixiuxiangmu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiuxiaozhishi`
--

DROP TABLE IF EXISTS `weixiuxiaozhishi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiuxiaozhishi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhishibiaoti` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '知识标题',
  `fengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `guzhangleixing` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '故障类型',
  `zhuyishixiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '注意事项',
  `weixiubuzhou` longtext COLLATE utf8mb4_unicode_ci COMMENT '维修步骤',
  `weihucuoshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '维护措施',
  `zhishixiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '知识详情',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修小知识';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiuxiaozhishi`
--

LOCK TABLES `weixiuxiaozhishi` WRITE;
/*!40000 ALTER TABLE `weixiuxiaozhishi` DISABLE KEYS */;
INSERT INTO `weixiuxiaozhishi` VALUES (1,'2026-02-20 10:58:48','社区公共照明路灯不亮','upload/weixiuxiaozhishi_社区公共照明路灯不亮1.jpg,upload/weixiuxiaozhishi_社区公共照明路灯不亮2.jpg,upload/weixiuxiaozhishi_社区公共照明路灯不亮3.jpg','照明故障','维修时需佩戴绝缘手套，使用绝缘工具；禁止在雨天露天维修','1.关闭路灯控制电源，拆卸灯罩检查灯泡是否烧毁，更换同型号合格灯泡；2.若灯泡正常，检查线路是否有破损、短路情况，用绝缘胶带修复破损处；3.检测开关接触是否良好，损坏则更换同规格开关；4.确认线路和开关正常后，通电测试','1.每季度巡检路灯灯泡状态，及时更换老化灯泡；2.雨季前检查线路绝缘层是否破损，做好防水处理；3.每月清洁灯罩灰尘，保证照明效果','社区路灯不亮多为灯泡老化或线路问题，维修核心是确保断电操作和绝缘安全，日常维护需定期排查户外线路的防水和老化情况，避免因短路引发安全隐患',1,1,1),(2,'2026-02-20 10:58:48','社区公共儿童游乐设施滑梯卡顿','upload/weixiuxiaozhishi_社区公共儿童游乐设施滑梯卡顿1.jpg,upload/weixiuxiaozhishi_社区公共儿童游乐设施滑梯卡顿2.jpg,upload/weixiuxiaozhishi_社区公共儿童游乐设施滑梯卡顿3.jpg','游乐设施故障','维修时禁止儿童在附近玩耍；避免用尖锐工具清理轨道，防止划伤','1.清理滑梯轨道内的杂物（如树叶、石子、塑料玩具）；2.用专用润滑剂涂抹轨道表面（避免使用油性润滑剂，防止儿童滑倒）；3.检查滑梯连接部位的螺丝是否松动，拧紧固定；4.若轨道变形，用专业工具矫正（金属轨道避免用力过猛导致断裂）','1.每日清洁滑梯轨道，及时清理杂物；2.每季度用专用润滑剂保养轨道；3.每月检查连接部位螺丝，做好防锈处理；4.定期检查轨道是否变形，及时矫正或更换','社区儿童游乐设施滑梯卡顿多为杂物堵塞或润滑不足，日常维护需重点做好轨道清洁和安全润滑，连接部位松动需及时紧固，确保儿童使用安全，轨道变形严重时需暂停使用并更换',2,2,2),(3,'2026-02-20 10:58:48','社区公共厕所冲水装置失灵','upload/weixiuxiaozhishi_社区公共厕所冲水装置失灵1.jpg,upload/weixiuxiaozhishi_社区公共厕所冲水装置失灵2.jpg,upload/weixiuxiaozhishi_社区公共厕所冲水装置失灵3.jpg','冲水故障','维修时关闭厕所进水阀；避免将杂物投入马桶，防止管道堵塞','1.检查冲水按钮是否卡顿，损坏则更换同规格按钮；2.打开水箱，检查进水阀、排水阀是否老化漏水，更换老化配件；3.若冲水无力，检查管道是否堵塞，用疏通工具清理管道；4.确认水压正常（若水压不足，联系物业调整）后，测试冲水效果','1.每月检查水箱配件，及时更换老化部件；2.每周清洁冲水按钮和出水口，避免堵塞；3.引导用户文明使用，不将纸巾、杂物投入马桶；4.定期检查管道，防止水垢或杂物堆积','社区公共厕所冲水装置失灵多为配件老化或管道堵塞，日常维护需重点关注水箱配件的更换和管道清洁，维修时需注意关闭进水阀，避免漏水导致地面湿滑引发安全隐患',3,3,3),(4,'2026-02-20 10:58:48','社区公共绿化带自动喷灌系统不出水','upload/weixiuxiaozhishi_社区公共绿化带自动喷灌系统不出水1.jpg,upload/weixiuxiaozhishi_社区公共绿化带自动喷灌系统不出水2.jpg,upload/weixiuxiaozhishi_社区公共绿化带自动喷灌系统不出水3.jpg','灌溉故障','维修时关闭喷灌系统电源和进水阀；避免在喷灌区域随意踩踏，防止水管破损','1.检查喷灌头是否堵塞，拆卸后清理内部杂质，安装回原位；2.查看水管是否有破裂、漏水，用接头修复或更换破损水管；3.检测水泵运行是否正常，有无异响，故障则联系专业人员维修；4.检查控制器设置是否正确，若失灵则重新编程或更换控制器','1.每周清洁喷灌头，避免杂质堵塞；2.每月检查水管是否有破损，及时修复；3.每季度检查水泵和控制器，做好维护保养；4.定期清理绿化带内的碎石、杂物，防止砸坏水管和喷灌头','社区绿化带自动喷灌系统不出水多为喷灌头堵塞或水管破损，日常维护核心是定期清洁喷灌头和检查水管，控制器和水泵故障需由专业人员维修，确保灌溉系统正常运行，保障绿化带植物生长',4,4,4),(5,'2026-02-20 10:58:48','社区公共座椅松动摇晃','upload/weixiuxiaozhishi_社区公共座椅松动摇晃1.jpg,upload/weixiuxiaozhishi_社区公共座椅松动摇晃2.jpg,upload/weixiuxiaozhishi_社区公共座椅松动摇晃3.jpg','结构故障','维修时避免坐在座椅上，防止倾倒；若焊接处开裂，禁止自行焊接','1.用扳手拧紧座椅靠背、坐垫和支架的固定螺丝；2.检查支架焊接处是否有开裂，轻微开裂可联系专业人员进行焊接修复，严重开裂需更换支架；3.查看地面安装基础是否平整，若下沉则调整垫片找平；4.测试座椅稳定性，确保无摇晃','1.每季度检查固定螺丝，及时拧紧；2.每年对焊接处进行防锈处理；3.避免在座椅上跳跃、踩踏，防止结构损坏','社区公共座椅松动多为螺丝松动或使用不当导致，日常维护需定期紧固螺丝和做好防锈处理，对于焊接开裂等结构性问题，需由专业人员维修，避免安全隐患',5,5,5),(6,'2026-02-20 10:58:48','社区公共自行车充电桩无法充电','upload/weixiuxiaozhishi_社区公共自行车充电桩无法充电1.jpg,upload/weixiuxiaozhishi_社区公共自行车充电桩无法充电2.jpg,upload/weixiuxiaozhishi_社区公共自行车充电桩无法充电3.jpg','充电故障','禁止用潮湿的手插拔充电接口；维修时张贴警示标识，断开充电桩电源','1.检查充电接口是否松动，重新插拔车辆充电插头；2.查看充电桩电源线是否有破损、老化，用绝缘胶带修复或更换电源线；3.检测充电桩显示面板是否正常，若显示故障则联系专业人员检修充电模块；4.检查车辆电池接口是否干净，清理杂质后重新连接','1.每日检查充电桩接口和电源线，避免破损；2.每周清洁充电接口，防止灰尘堆积；3.每季度请专业机构检测充电模块和电路系统；4.引导用户规范插拔充电接口，避免暴力操作','社区公共自行车充电桩充电故障多为接口或线路问题，日常维护需重点关注接口清洁和线路安全，充电模块故障需由专业人员维修，禁止非专业人员拆卸充电桩内部部件',6,6,6),(7,'2026-02-20 10:58:48','社区公共健身器材跑步机无法启动','upload/weixiuxiaozhishi_社区公共健身器材跑步机无法启动1.jpg,upload/weixiuxiaozhishi_社区公共健身器材跑步机无法启动2.jpg,upload/weixiuxiaozhishi_社区公共健身器材跑步机无法启动3.jpg','启动故障','维修前务必断开电源，避免带电操作；禁止私自拆卸电机核心部件','1.检查电源插头是否插紧，插座是否通电；2.等待电机冷却（约30分钟）后尝试重启；3.打开控制面板，检查线路接头是否松动，重新插拔牢固；4.若仍无法启动，联系专业维修人员检测电机','1.每周检查电源插头和线路是否完好；2.每月清理跑步机底部灰尘，保持通风；3.避免长时间连续使用（单次不超过1小时）','跑步机是社区高频使用器材，启动故障多由电源接触问题或过载保护引起，日常维护需重点关注电源安全和电机散热，非专业人员切勿拆卸电机和控制面板',7,7,7),(8,'2026-02-20 10:58:48','社区电梯门无法正常关闭','upload/weixiuxiaozhishi_社区电梯门无法正常关闭1.jpg,upload/weixiuxiaozhishi_社区电梯门无法正常关闭2.jpg,upload/weixiuxiaozhishi_社区电梯门无法正常关闭3.jpg','电梯故障','禁止强行扒门或用物体阻挡关门；维修时需张贴“维修中”警示标识，切断电梯电源','1.检查门轨道是否有杂物（如碎石、塑料袋），清理异物；2.检测门机传感器是否灵敏，用清洁剂擦拭传感器探头，若损坏则更换同型号传感器；3.检查门机电机运行是否正常，有无异响，损坏则联系专业人员维修；4.排查控制电路接线是否松动，重新紧固接线','1.每日清洁电梯门轨道，避免异物堆积；2.每月检查门机传感器和电机状态，做好润滑保养；3.每半年请专业机构检测控制电路和门机系统','电梯门关闭故障直接影响使用安全，维修需优先排查异物和传感器问题，日常维护重点在于轨道清洁和部件润滑，严禁非专业人员拆卸门机系统',8,8,8);
/*!40000 ALTER TABLE `weixiuxiaozhishi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密码',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `pquestion` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保问题',
  `panswer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保答案',
  `status` int(11) DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuming` (`yonghuming`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2026-02-20 10:58:48','006','黄晓彤','e10adc3949ba59abbe56e057f20f883e','女','13490123456','upload/yonghu_touxiang1.jpg','密保问题1','密保答案1',0),(12,'2026-02-20 10:58:48','003','林书豪','e10adc3949ba59abbe56e057f20f883e','男','13401234567','upload/yonghu_touxiang2.jpg','密保问题2','密保答案2',0),(13,'2026-02-20 10:58:48','008','杨洁','e10adc3949ba59abbe56e057f20f883e','女','13456789012','upload/yonghu_touxiang3.jpg','密保问题3','密保答案3',0),(14,'2026-02-20 10:58:48','001','孙伟','e10adc3949ba59abbe56e057f20f883e','女','13423456789','upload/yonghu_touxiang4.jpg','密保问题4','密保答案4',0),(15,'2026-02-20 10:58:48','007','黄磊','e10adc3949ba59abbe56e057f20f883e','男','13467890123','upload/yonghu_touxiang5.jpg','密保问题5','密保答案5',0),(16,'2026-02-20 10:58:48','005','林小雨','e10adc3949ba59abbe56e057f20f883e','男','13434567890','upload/yonghu_touxiang6.jpg','密保问题6','密保答案6',0),(17,'2026-02-20 10:58:48','004','高雪','e10adc3949ba59abbe56e057f20f883e','女','13567890123','upload/yonghu_touxiang7.jpg','密保问题7','密保答案7',0),(18,'2026-02-20 10:58:48','002','李思远','e10adc3949ba59abbe56e057f20f883e','女','13556789012','upload/yonghu_touxiang8.jpg','密保问题8','密保答案8',0);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-20 19:52:15
