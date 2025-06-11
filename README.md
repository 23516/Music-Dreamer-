# 音乐平台项目

[![Spring Boot](https://img.shields.io/badge/Spring_Boot-2.7.3-green.svg)](https://spring.io/projects/spring-boot)
[![Spring Cloud](https://img.shields.io/badge/Spring_Cloud-2021.0.4-blue.svg)](https://spring.io/projects/spring-cloud)
[![Vue.js](https://img.shields.io/badge/Vue.js-3.2.13-brightgreen.svg)](https://vuejs.org/)
[![License](https://img.shields.io/badge/license-MIT-orange.svg)](LICENSE)

基于SpringBoot + SpringCloud + Vue3的分布式音乐平台，包含用户系统、音乐管理、歌单推荐、在线播放等核心功能。

## 技术栈
### 后端
- **核心框架**: Spring Boot 2.7.3 + Spring Cloud 2021.0.4
- **服务注册**: Nacos
- **服务调用**: OpenFeign
- **负载均衡**: Ribbon
- **熔断降级**: Hystrix/Sentinel
- **配置中心**: Spring Cloud Config
- **数据库**: MySQL 8.0 + Redis 6 + Elasticsearch 7
- **文件存储**: MinIO/阿里云OSS
- **安全框架**: Spring Security + JWT

### 前端
- **框架**: Vue 2 + TypeScript
- **UI库**: Element Plus
- **状态管理**: Pinia
- **路由**: Vue Router 
- **构建工具**: webpack

### 部署
- **容器化**: Docker
- **编排**: Docker Compose
- **网关**: Spring Cloud Gateway
- **监控**: Spring Boot Admin + Prometheus

## 功能模块
| 模块         | 功能描述                     |
|--------------|------------------------------|
| 用户中心     | 注册/登录/个人资料/会员体系  |
| 音乐管理     | 歌曲上传/分类/标签/版权管理  |
| 歌单系统     | 创建/收藏/分享/智能推荐      |
| 播放引擎     | 在线播放/歌词同步/音质选择   |
| 社交互动     | 评论/点赞/关注/动态分享      |
| 数据分析     | 听歌统计/热门榜单/个性化推荐 |

## 快速开始
### 环境准备
- JDK 17+
- Node.js 16+
- MySQL 8.0+
- Redis 6.0+
- Maven 3.8+

### 后端启动
```bash
# 克隆项目
git clone https://github.com/yourusername/music-platform.git

# 启动注册中心
cd music-eureka-server
mvn spring-boot:run

# 启动用户服务
cd ../user-service
mvn spring-boot:run

# 启动音乐服务
cd ../music-service
mvn spring-boot:run

# 启动网关
cd ../api-gateway
mvn spring-boot:run