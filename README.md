# Flutter 学习指南

> 基于本仓库 7 个真实项目，按难度递进排列，帮助你系统掌握 Flutter 开发。

---

## 学习路径总览

```
阶段一：UI 基础（无状态）
  ├── 1. Birthday Card App   → 图片 / 资源加载
  └── 2. Business Card App   → 布局 + 字体 + 样式

阶段二：交互 & 状态
  └── 3. Basketball Counter  → setState / 有状态组件

阶段三：媒体 & 组件化
  ├── 4. Tunes Player App    → 音频播放 + Widget 拆分
  └── 5. Toku（日语学习）    → 多页导航 + 音频 + 组件复用

阶段四：网络请求
  ├── 6. News App            → FutureBuilder + Dio + 数据模型
  └── 7. Store App           → REST CRUD + 服务层 + 多路由

阶段五：状态管理 & 后端集成
  ├── 8. Weather App         → Provider 状态管理
  └── 9. Chat App            → Firebase 认证 + Firestore 实时数据库
```

---

## 阶段一：UI 基础（无状态 Widget）

### 项目 1 — Birthday Card App

**目录**：`birthday card app/`
**难度**：⭐
**核心概念**：StatelessWidget、资源图片、基础布局

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `StatelessWidget` | Flutter 最基础的组件类型，无状态，只负责渲染 |
| `MaterialApp` + `Scaffold` | Flutter 应用骨架结构 |
| `Image.asset()` | 加载本地图片资源 |
| `pubspec.yaml` assets | 声明并注册图片资源 |
| `Center` / `Container` | 基础布局 Widget |

#### 关键代码结构

```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.teal,
        body: Center(
          child: Image(image: AssetImage('images/birthday_card.png')),
        ),
      ),
    );
  }
}
```

#### 练习任务
- [ ] 替换图片，尝试不同的 `BoxFit` 模式
- [ ] 添加文字叠加在图片上（`Stack` + `Positioned`）

---

### 项目 2 — Business Card App

**目录**：`busniess_card_app/`
**难度**：⭐⭐
**核心概念**：布局组合、自定义字体、`Card` 与 `ListTile`

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `Column` / `Row` | 垂直 / 水平线性布局 |
| `CircleAvatar` | 圆形头像 Widget |
| `Card` + `ListTile` | Material 卡片与列表项 |
| `Icon` | Material 图标使用 |
| `Divider` | 分割线 |
| 自定义字体 | 在 `pubspec.yaml` 中引入 Google Fonts |

#### 关键代码结构

```dart
Card(
  child: ListTile(
    leading: Icon(Icons.phone, color: Colors.teal),
    title: Text('+20 123 456 7890'),
  ),
)
```

#### 练习任务
- [ ] 修改颜色主题，实现暗色名片
- [ ] 添加社交媒体链接（GitHub、LinkedIn）
- [ ] 尝试 `Padding` / `Margin` 调整间距

---

## 阶段二：交互 & 状态管理基础

### 项目 3 — Basketball Counter App

**目录**：`basketball_counter_app/`
**难度**：⭐⭐
**核心概念**：StatefulWidget、setState、按钮交互

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `StatefulWidget` | 有状态组件，数据变化时自动重建 UI |
| `setState()` | 触发 UI 刷新的核心方法 |
| `ElevatedButton` | Material 按钮 |
| `VerticalDivider` | 垂直分割线，用于双栏布局 |
| `Expanded` | 平分剩余空间 |

#### 关键代码结构

```dart
class _HomePageState extends State<HomePage> {
  int teamAScore = 0;

  void addPoints(int points) {
    setState(() {
      teamAScore += points;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text('$teamAScore');
  }
}
```

#### StatefulWidget 生命周期（重要）
```
createState() → initState() → build() → setState() → build() → dispose()
```

#### 练习任务
- [ ] 添加「撤销上次得分」功能
- [ ] 记录每次得分历史（用 `List` 存储）
- [ ] 添加倒计时功能

---

## 阶段三：媒体播放 & 组件化

### 项目 4 — Tunes Player App

**目录**：`tunes_player_app/`
**难度**：⭐⭐⭐
**核心概念**：音频播放、Widget 拆分、数据模型

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `audioplayers` 插件 | 播放本地 / 网络音频 |
| `GestureDetector` | 手势检测（点击、长按等） |
| `Model` 类 | 将数据与行为封装在 Dart 类中 |
| `Expanded` + `Row` | 均分横向空间 |
| Widget 拆分 | 将 UI 抽成独立的 Widget 文件 |

#### 架构分层

```
lib/
├── main.dart
├── views/tune_view.dart        # 页面 UI
├── models/tune_model.dart      # 数据 + 播放逻辑
└── widgets/tune_item.dart      # 可复用 Widget
```

#### 关键代码

```dart
class TuneModel {
  final String note;
  final Color color;
  final String audioAsset;

  void play() {
    AudioPlayer().play(AssetSource(audioAsset));
  }
}
```

#### 练习任务
- [ ] 添加音量控制滑块
- [ ] 显示当前播放的音符名称
- [ ] 添加停止播放按钮

---

### 项目 5 — Toku（日语学习 App）

**目录**：`toku/`
**难度**：⭐⭐⭐
**核心概念**：多页面导航、`ListView`、组件复用

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `Navigator.push()` | 页面跳转（命名路由 / 匿名路由） |
| `ListView.builder()` | 动态列表渲染 |
| `GestureDetector` | 点击触发音频播放 |
| 组件拆分 | `components/` 目录存放可复用组件 |
| 资源管理 | 大量图片 + 音频资源的 pubspec 声明 |

#### 项目结构

```
lib/
├── screens/          # 5 个页面（首页、数字、家庭成员、颜色、短语）
├── models/           # 数据模型（Item、Phrase）
└── components/       # 可复用 UI 组件
```

#### 导航模式

```dart
// 跳转到新页面
Navigator.push(context, MaterialPageRoute(
  builder: (context) => NumbersPage(),
));

// 返回
Navigator.pop(context);
```

#### 练习任务
- [ ] 添加「收藏」功能，用 `List` 保存收藏项
- [ ] 添加搜索栏过滤列表内容
- [ ] 实现测验模式（随机显示单词，猜对应中文）

---

## 阶段四：网络请求 & REST API

### 项目 6 — News App

**目录**：`news_app/`
**难度**：⭐⭐⭐⭐
**核心概念**：HTTP 请求、`FutureBuilder`、JSON 解析、数据模型

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `Dio` HTTP 客户端 | 发起 GET 请求，处理响应 |
| `FutureBuilder` | 根据异步 Future 状态构建不同 UI |
| JSON 解析 | `fromJson()` 工厂构造函数 |
| Service 层 | 将 API 调用封装成独立服务类 |
| 数据模型 | `ArticleModel`、`CategoryModel` |

#### 架构分层

```
lib/
├── models/           # 数据模型（fromJson 解析）
├── services/         # API 服务（封装 HTTP 请求）
├── views/            # 页面（HomeView、CategoryView）
└── widgets/          # UI 组件（NewsTile、CategoryCard）
```

#### FutureBuilder 模式（重点）

```dart
FutureBuilder<List<ArticleModel>>(
  future: newsService.getArticles(category),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    } else if (snapshot.hasError) {
      return Text('Error: ${snapshot.error}');
    } else {
      return ListView.builder(
        itemCount: snapshot.data!.length,
        itemBuilder: (context, index) => NewsTile(snapshot.data![index]),
      );
    }
  },
)
```

#### JSON 解析模式

```dart
class ArticleModel {
  final String title;
  final String description;

  ArticleModel.fromJson(Map<String, dynamic> json)
    : title = json['title'],
      description = json['description'];
}
```

#### 练习任务
- [ ] 添加下拉刷新（`RefreshIndicator`）
- [ ] 实现「离线缓存」（将数据保存到本地）
- [ ] 添加文章详情页

---

## 阶段五：状态管理 & 后端集成

### 项目 7 — Weather App

**目录**：`weather_app_setup-main/`
**难度**：⭐⭐⭐⭐⭐
**核心概念**：Provider 状态管理、动态主题、响应式 UI

#### 学什么

| 知识点 | 说明 |
|--------|------|
| `Provider` 包 | Flutter 推荐的状态管理方案 |
| `ChangeNotifier` | 数据变化通知 UI 更新 |
| `Consumer` / `context.watch` | 监听 Provider 状态 |
| 动态主题 | 根据天气状况改变 App 颜色 |
| 搜索页面 | `SearchPage` + 城市搜索 |

#### Provider 核心概念

```dart
// 1. 定义 Provider
class WeatherProvider extends ChangeNotifier {
  WeatherModel? weatherData;

  Future<void> getWeather(String city) async {
    weatherData = await weatherService.fetchWeather(city);
    notifyListeners(); // 通知所有监听者刷新 UI
  }
}

// 2. 注册 Provider（在 main.dart）
ChangeNotifierProvider(
  create: (context) => WeatherProvider(),
  child: MyApp(),
)

// 3. 在 Widget 中消费
Consumer<WeatherProvider>(
  builder: (context, provider, child) {
    return Text(provider.weatherData?.city ?? 'Unknown');
  },
)
```

#### 为什么需要 Provider？

| 场景 | setState | Provider |
|------|---------|---------|
| 单页面状态 | 够用 | 过度 |
| 跨页面共享数据 | 复杂 | 简单 |
| 深层组件传数据 | prop drilling | 直接获取 |

#### 练习任务
- [ ] 添加多城市收藏功能
- [ ] 实现 5 日天气预报
- [ ] 使用 `context.read()` 和 `context.watch()` 替换 Consumer

---

## 核心知识速查

### Widget 类型对比

| 类型 | 用途 | 示例 |
|------|------|------|
| `StatelessWidget` | 只显示，不变化 | 名片、欢迎页 |
| `StatefulWidget` | 有内部状态，会变化 | 计数器、表单 |

### 状态管理方案对比

| 方案 | 适用场景 | 项目示例 |
|------|---------|---------|
| `setState` | 单 Widget 内部状态 | Basketball Counter |
| `FutureBuilder` | 单次异步数据加载 | News App |
| `StreamBuilder` | 持续数据流（实时） | Chat App |
| `Provider` | 跨 Widget / 跨页面共享 | Weather App |

### 常用插件汇总

| 插件 | 用途 | 使用项目 |
|------|------|---------|
| `http` | 简单 HTTP 请求 | Store App, Weather App |
| `dio` | 强大 HTTP 客户端 | News App |
| `audioplayers` | 音频播放 | Tunes, Toku |
| `provider` | 状态管理 | Weather App |
| `firebase_auth` | 用户认证 | Chat App |
| `cloud_firestore` | 实时数据库 | Chat App |
| `font_awesome_flutter` | 图标库 | Store App |

### 布局 Widget 速查

```
垂直排列    → Column
水平排列    → Row
层叠覆盖    → Stack
占满剩余空间 → Expanded / Flexible
内边距      → Padding
居中        → Center
卡片        → Card
列表        → ListView / ListView.builder
网格        → GridView
```

---

## 学习建议

1. **理解再记忆**：重点理解 `StatefulWidget`、`FutureBuilder`、`Provider` 这三个核心概念
2. **多看报错**：Flutter 的错误信息很详细，学会阅读 Stack Trace
3. **查阅官方文档**：[flutter.dev](https://flutter.dev) 和 [pub.dev](https://pub.dev) 是最好的参考

---

*文档基于本仓库 9 个项目生成 | 2026-03-22*
