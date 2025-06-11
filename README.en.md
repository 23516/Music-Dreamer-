
# Music Platform Project

[![Spring Boot](https://img.shields.io/badge/Spring_Boot-2.7.3-green.svg)](https://spring.io/projects/spring-boot)
[![Spring Cloud](https://img.shields.io/badge/Spring_Cloud-2021.0.4-blue.svg)](https://spring.io/projects/spring-cloud)
[![Vue.js](https://img.shields.io/badge/Vue.js-3.2.13-brightgreen.svg)](https://vuejs.org/)
[![License](https://img.shields.io/badge/license-MIT-orange.svg)](LICENSE)

Distributed music platform based on SpringBoot + SpringCloud + Vue3, featuring user system, music management, playlist recommendations and online playback.

## Tech Stack
### Backend
- **Core Framework**: Spring Boot 2.7.3 + Spring Cloud 2021.0.4
- **Service Registry**: Eureka/Nacos
- **Service Call**: OpenFeign
- **Load Balancing**: Ribbon
- **Circuit Breaker**: Hystrix/Sentinel
- **Config Center**: Spring Cloud Config
- **Database**: MySQL 8.0 + Redis 6 + Elasticsearch 7
- **File Storage**: MinIO/Aliyun OSS
- **Security**: Spring Security + JWT

### Frontend
- **Framework**: Vue 3 + TypeScript
- **UI Library**: Element Plus
- **State Management**: Pinia
- **Routing**: Vue Router 4
- **Build Tool**: Vite

### Deployment
- **Containerization**: Docker
- **Orchestration**: Docker Compose
- **API Gateway**: Spring Cloud Gateway
- **Monitoring**: Spring Boot Admin + Prometheus

## Features
| Module        | Description                      |
|---------------|----------------------------------|
| User Center   | Register/Login/Profile/VIP       |
| Music Management | Upload/Categorize/Tag/Copyright |
| Playlist System | Create/Collect/Share/Recommend |
| Player Engine | Streaming/Lyrics Sync/Quality Select |
| Social        | Comments/Likes/Follow/Share      |
| Analytics     | Listening Stats/Charts/Recommendations |

## Quick Start
### Prerequisites
- JDK 17+
- Node.js 16+
- MySQL 8.0+
- Redis 6.0+
- Maven 3.8+

### Backend Startup
```bash
# Clone project
git clone https://github.com/yourusername/music-platform.git

# Start registry
cd music-eureka-server
mvn spring-boot:run

# Start user service
cd ../user-service
mvn spring-boot:run

# Start music service
cd ../music-service
mvn spring-boot:run

# Start API gateway
cd ../api-gateway
mvn spring-boot:run