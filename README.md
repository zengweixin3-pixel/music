# 风吟乐馆 - 网易云风格音乐播放平台

## 项目简介
这是一个模仿网易云音乐风格的音乐播放网站，采用前后端分离架构：
- 前端：Angular 17
- 后端：Spring Boot 3.2
- 数据库：MySQL 8.0
- AI集成：阿里云百炼大模型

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
├── frontend/        # Angular前端
│   ├── src/
│   │   └── app/
│   │       ├── models/      # 数据模型
│   │       ├── services/    # 服务层
│   │       ├── components/  # 组件
│   │       └── ...
│   ├── package.json
│   └── angular.json
├── database/        # 数据库脚本
│   └── init.sql     # 完整初始化脚本
├── musicDatasoure/  # 音乐资源文件
│   ├── qu/          # 音频文件
│   └── ci/          # 歌词文件
├── image/           # 图片资源
├── start-backend.bat # 后端启动脚本
└── start-frontend.bat # 前端启动脚本
```

## 功能特性

### 核心功能
- 用户注册和登录（JWT认证）
- 热门歌曲推荐（按收藏+评论排序）
- 歌手列表展示
- 专辑浏览
- 在线音乐播放（进度条、音量控制）
- 实时歌词同步显示
- 音乐详情页
- 歌曲搜索（按歌名、歌手名）
- 歌曲下载

### 社交功能
- 用户个人主页
- 粉丝/关注系统
- 私信功能（互关用户可无限发消息，非互关各只能发一条）
- 音乐分享功能（分享给互关好友，聊天界面展示音乐卡片）
- 未读消息提醒（红点+数量）
- 歌曲评论功能
- 歌曲收藏功能
- 谁是歌神排行榜（按收藏歌曲数排名）

### AI功能
- AI音乐助手（右下角可拖动）
- 智能歌曲推荐
- 情绪分析推荐（根据心情推荐歌曲）
- 场景匹配推荐（学习、运动、聚会等）
- 歌手匹配推荐
- 自然语言播放控制

### 其他功能
- 累计听歌时长统计
- 用户管理（管理员）
- 编辑个人资料

## 环境要求
- JDK 17+
- Node.js 18+
- MySQL 8.0+
- Maven 3.6+

## 快速开始

### 1. 数据库配置
在MySQL中执行数据库初始化脚本：
```sql
source database/init.sql
```

或直接在MySQL客户端中运行 `database/init.sql` 文件，将自动创建数据库、表结构和初始数据。

修改 `backend/src/main/resources/application.properties` 中的数据库配置：
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/music_cloud?useSSL=false&serverTimezone=UTC&characterEncoding=utf8
spring.datasource.username=root
spring.datasource.password=your_password
```

### 2. AI配置（可选）
如需使用AI功能，在 `application.properties` 中配置阿里云百炼API：
```properties
bailian.api.key=your_api_key
bailian.api.url=https://dashscope.aliyuncs.com/compatible-mode/v1/chat/completions
bailian.model=qwen-turbo
```

### 3. 启动后端
方式一：使用启动脚本
```bash
start-backend.bat
```

方式二：手动启动
```bash
cd backend
mvn clean install
mvn spring-boot:run
```

后端将在 http://localhost:8080 启动

### 4. 启动前端
方式一：使用启动脚本
```bash
start-frontend.bat
```

方式二：手动启动
```bash
cd frontend
npm install
npm start
```

前端将在 http://localhost:4200 启动

### 5. 访问应用
打开浏览器访问：http://localhost:4200

## 默认账号
| 用户名 | 密码 | 昵称 |
|--------|------|------|
| admin | admin123 | 管理员 |
| 王小美 | admin123 | 小美 |
| 李明 | admin123 | 明哥 |
| 张三 | admin123 | 阿三 |
| 李华 | admin123 | 华仔 |
| 王芳 | admin123 | 芳芳 |
| 赵六 | admin123 | 六哥 |
| 小红 | admin123 | 红红 |

## API接口

### 认证接口
- POST /api/auth/register - 用户注册
- POST /api/auth/login - 用户登录
- PUT /api/auth/profile - 更新用户资料

### 歌曲接口
- GET /api/songs - 获取所有歌曲
- GET /api/songs/{id} - 获取歌曲详情
- GET /api/songs/top - 获取热门歌曲
- GET /api/songs/search - 搜索歌曲
- POST /api/songs/{id}/play - 增加播放次数

### 歌手接口
- GET /api/artists - 获取所有歌手
- GET /api/artists/{id} - 获取歌手详情

### 专辑接口
- GET /api/albums - 获取所有专辑
- GET /api/albums/{id} - 获取专辑详情

### 收藏接口
- GET /api/liked-songs/user/{userId} - 获取用户收藏列表
- POST /api/liked-songs/like - 收藏歌曲
- DELETE /api/liked-songs/unlike - 取消收藏
- GET /api/liked-songs/check - 检查是否已收藏

### 评论接口
- GET /api/comments/song/{songId} - 获取歌曲评论
- POST /api/comments - 发表评论
- DELETE /api/comments/{id} - 删除评论

### 关注接口
- POST /api/follow/follow - 关注用户
- DELETE /api/follow/unfollow - 取消关注
- GET /api/follow/check - 检查关注状态
- GET /api/follow/followers/{userId} - 获取粉丝列表
- GET /api/follow/following/{userId} - 获取关注列表
- GET /api/follow/counts/{userId} - 获取关注/粉丝数

### 消息接口
- GET /api/messages/conversations - 获取会话列表
- GET /api/messages/conversation/{userId1}/{userId2} - 获取聊天记录
- POST /api/messages/send - 发送消息
- POST /api/messages/share-song - 分享歌曲
- GET /api/messages/unread-count - 获取未读消息数
- PUT /api/messages/read/{messageId} - 标记已读
- PUT /api/messages/conversation/read/{userId1}/{userId2} - 标记会话已读
- GET /api/messages/can-send - 检查发送权限
- GET /api/messages/mutual-friends - 获取互关好友列表

### AI接口
- POST /api/ai/chat - AI对话（支持歌曲推荐和播放）

### 排行榜接口
- GET /api/users/ranking - 获取歌神排行榜

### 用户管理接口
- GET /api/users - 获取所有用户
- GET /api/users/{id} - 获取用户详情
- PUT /api/users/{id} - 更新用户信息
- DELETE /api/users/{id} - 删除用户
- PUT /api/users/{id}/listening-time - 更新听歌时长

## 技术栈

### 后端技术
- Spring Boot 3.2.0
- Spring Data JPA
- Spring Security
- MySQL Connector
- JWT (jsonwebtoken)
- Lombok
- RestTemplate (AI API调用)

### 前端技术
- Angular 17
- TypeScript
- RxJS
- Angular Router
- Angular HTTP Client
- HTML5 Audio API

## AI助手使用说明

### 直接播放歌曲
- "播放晴天"
- "来首七里香"
- "我想听稻香"

### 歌手匹配
- "我想听周杰伦的歌"
- "来首陈奕迅的歌"

### 情绪推荐
- "今天心情不好" → 推荐治愈系歌曲
- "我很开心" → 推荐欢快歌曲
- "好累啊" → 推荐舒缓歌曲

### 场景推荐
- "我要学习" → 推荐轻音乐
- "要去跑步" → 推荐节奏感强的歌曲
- "聚会用的歌" → 推荐热门流行歌曲

## 音乐数据说明
项目预置以下音乐数据：
- **10首歌曲**：晴天、七里香、稻香、江南、十年、一千年以后、K歌之王、夜曲、水星记、身骑白马
- **5位歌手**：周杰伦、林俊杰、陈奕迅、郭顶、徐佳莹
- **8个用户**：管理员及测试用户
- 所有歌曲均包含可播放的音频和歌词

## 注意事项
1. 确保MySQL服务已启动
2. 音频文件位于 `musicDatasoure/qu/` 目录
3. 歌词文件位于 `musicDatasoure/ci/` 目录
4. 建议使用Chrome或Edge浏览器获得最佳体验
5. AI功能需要配置阿里云百炼API Key

## 许可证
MIT License
