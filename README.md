# 音乐云 - 网易云风格音乐播放平台

## 项目简介
这是一个模仿网易云音乐风格的音乐播放网站，采用前后端分离架构：
- 前端：Angular 17
- 后端：Spring Boot 3.2
- 数据库：MySQL 8.0

## 项目结构
```
音乐云/
├── backend/          # Spring Boot后端
│   ├── src/
│   │   └── main/
│   │       ├── java/com/music/
│   │       │   ├── entity/        # 实体类
│   │       │   ├── repository/    # 数据访问层
│   │       │   ├── service/       # 业务逻辑层
│   │       │   ├── controller/    # 控制器
│   │       │   ├── config/        # 配置类
│   │       │   ├── dto/           # 数据传输对象
│   │       │   └── util/          # 工具类
│   │       └── resources/
│   │           └── application.properties
│   └── pom.xml
└── frontend/        # Angular前端
    ├── src/
    │   └── app/
    │       ├── models/      # 数据模型
    │       ├── services/    # 服务层
    │       ├── components/  # 组件
    │       └── ...
    ├── package.json
    └── angular.json
```

## 功能特性
- 用户注册和登录
- 热门歌曲推荐
- 歌手列表展示
- 专辑浏览
- 在线音乐播放
- 播放列表管理
- 播放统计

## 环境要求
- JDK 17+
- Node.js 18+
- MySQL 8.0+
- Maven 3.6+

## 快速开始

### 1. 数据库配置
创建MySQL数据库：
```sql
CREATE DATABASE music_cloud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

或者使用提供的SQL脚本：
```bash
mysql -u root -p < database/init.sql
```

修改 `backend/src/main/resources/application.properties` 中的数据库配置：
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/music_cloud?useSSL=false&serverTimezone=UTC&characterEncoding=utf8
spring.datasource.username=root
spring.datasource.password=your_password
```

### 2. 启动后端
```bash
cd backend
mvn clean install
mvn spring-boot:run
```

后端将在 http://localhost:8080 启动

### 3. 启动前端
```bash
cd frontend
npm install
npm start
```

前端将在 http://localhost:4200 启动

### 4. 访问应用
打开浏览器访问：http://localhost:4200

## 默认账号
- 用户名：admin
- 密码：admin123

## API接口

### 认证接口
- POST /api/auth/register - 用户注册
- POST /api/auth/login - 用户登录

### 歌曲接口
- GET /api/songs - 获取所有歌曲
- GET /api/songs/{id} - 获取歌曲详情
- GET /api/songs/top - 获取热门歌曲
- GET /api/songs/artist/{artistId} - 获取歌手的歌曲
- GET /api/songs/album/{albumId} - 获取专辑的歌曲
- POST /api/songs/{id}/play - 增加播放次数

### 歌手接口
- GET /api/artists - 获取所有歌手
- GET /api/artists/{id} - 获取歌手详情

### 专辑接口
- GET /api/albums - 获取所有专辑
- GET /api/albums/{id} - 获取专辑详情
- GET /api/albums/artist/{artistId} - 获取歌手的专辑

### 播放列表接口
- GET /api/playlists - 获取所有播放列表
- GET /api/playlists/{id} - 获取播放列表详情
- GET /api/playlists/user/{userId} - 获取用户的播放列表
- POST /api/playlists - 创建播放列表
- POST /api/playlists/{playlistId}/songs/{songId} - 添加歌曲到播放列表
- DELETE /api/playlists/{playlistId}/songs/{songId} - 从播放列表移除歌曲

## 技术栈

### 后端技术
- Spring Boot 3.2.0
- Spring Data JPA
- Spring Security
- MySQL Connector
- JWT (jsonwebtoken)
- Lombok

### 前端技术
- Angular 17
- TypeScript
- RxJS
- Angular Router
- Angular HTTP Client

## 注意事项
1. 首次启动后端会自动创建示例数据
2. 音频文件使用SoundHelix提供的免费示例音乐，可直接播放
3. 建议使用Chrome或Edge浏览器获得最佳体验
4. 确保MySQL服务已启动
5. 已预置8首歌曲、3位歌手、3张专辑的完整数据
6. 歌曲包含歌词信息，可在播放时查看

## 开发建议
- 修改音频文件路径以使用本地或云存储
- 添加图片上传功能用于专辑封面和歌手头像
- 实现歌词显示功能
- 添加歌曲搜索功能
- 实现用户收藏功能
- 添加歌曲评论功能
- 实现个性化推荐算法

## 音乐数据说明
项目已预置以下音乐数据：
- **8首歌曲**：七里香、江南、稻香、十年、晴天、一千年以后、K歌之王、夜曲
- **3位歌手**：周杰伦、林俊杰、陈奕迅
- **3张专辑**：七里香、江南、十年
- 所有歌曲均包含可播放的音频URL和歌词
- 歌手和专辑均配有封面图片

音频来源：SoundHelix免费示例音乐（可用于测试和演示）

## 许可证
MIT License