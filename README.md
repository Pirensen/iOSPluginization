# iOSPluginization - iOS 插件化架构

一个基于 CocoaPods 的 iOS 组件化架构实现，展示如何通过插件化设计支持模块的动态加载和灵活组合。

## 项目概述

iOSPluginization 是一个完整的 iOS 插件化架构示例项目，采用模块化设计，支持：
- ✅ 独立模块的动态加载
- ✅ 模块的按需集成
- ✅ 优雅的模块降级机制
- ✅ 松耦合的模块间通信
- ✅ 团队并行开发

## 架构设计

### 项目结构

```
iOSPluginization/
├── IMModule/                       # 壳工程（主应用）
│   ├── AppDelegate.swift
│   ├── MainTabBarController.swift   # Tab页面路由
│   └── CustomTabBar/                # 自定义底部导航
├── Modules/                        # 模块目录
│   ├── IMBaseModule/              # 基础模块（必需）
│   │   ├── Classes/
│   │   ├── IMBaseModule.podspec
│   │   └── ...
│   ├── IMHomeModule/              # 主页模块（必需）
│   ├── IMChatModule/              # 聊天模块（必需）
│   ├── IMCommunityModule/         # 社区模块（必需）
│   └── IMProfileModule/           # 用户资料模块（可选）
├── Podfile                        # CocoaPods 依赖配置
├── .gitignore                     # Git 忽略规则
└── README.md                      # 项目文档
```

### 核心特性

1. **插件化架构**
   - 每个功能模块都是独立的 Pod，可以单独开发、测试和版本控制
   - 通过模块协议 (ModuleProtocol) 实现统一的模块接口

2. **动态加载**
   - 通过 ModuleManager 在运行时动态检测和加载可用模块
   - 支持条件编译和运行时模块开关

3. **优雅降级**
   - 当某个可选模块不存在时，应用不会崩溃，会自动跳过该模块
   - 主应用自适应可用模块，自动调整 UI 展示

4. **松耦合设计**
   - 模块间通过协议通信，避免直接依赖
   - 所有模块仅依赖基础模块 (IMBaseModule)
   - 支持通知、路由等消息分发机制

## 核心组件

### 1. IMBaseModule - 基础模块

基础模块提供所有模块都需要的核心功能：

| 组件 | 描述 |
|-----|------|
| **ModuleProtocol** | 模块协议，所有功能模块必须实现 |
| **ModuleManager** | 模块管理器，负责模块的发现、注册和创建 |
| **BaseViewController** | 基础视图控制器，提供通用功能和工具方法 |
| **ModuleEntry** | 模块入口类，实现动态加载的入口点 |

### 2. 功能模块

每个功能模块都是独立的 Pod，包含：

- **ModuleEntry**: 模块入口类，实现 ModuleProtocol
- **ViewController**: 具体的功能实现
- **Services**: 业务逻辑层
- **podspec**: Pod 配置文件

#### 必需模块
- **IMHomeModule**: 主页/首页模块
- **IMChatModule**: 聊天/消息模块  
- **IMCommunityModule**: 社区/动态模块

#### 可选模块
- **IMProfileModule**: 用户资料/我的模块

## 快速开始

### 1. 克隆项目

```bash
git clone https://github.com/yourusername/iOSPluginization.git
cd iOSPluginization
```

### 2. 安装依赖

```bash
pod install
```

### 3. 打开项目

```bash
open IMModule.xcworkspace
```

⚠️ **务必使用 `.xcworkspace` 而不是 `.xcodeproj`**

### 4. 运行应用

在 Xcode 中选择 IMModule target，点击运行即可。

## 插件化演示

### 测试模块的按需集成

在 `Podfile` 中注释掉可选模块，观察应用的自适应行为：

```ruby
# 注释掉 IMProfileModule，应用会自动移除"我的"tab
# pod 'IMProfileModule', :path => './Modules/IMProfileModule'
```

然后重新执行 `pod install`：

```bash
pod install
```

应用将自动检测到模块不可用，底部导航栏会自动移除对应的 Tab，不会出现任何崩溃或错误。

### 动态加载的工作原理

1. **启动时检测**: AppDelegate 启动时，ModuleManager 会通过反射扫描所有实现了 ModuleProtocol 的 ModuleEntry
2. **动态创建**: 根据检测结果，动态创建对应的视图控制器
3. **自动适配**: 如果某个模块不可用，自动跳过，底部导航栏自动调整

## 模块开发指南

### 创建新模块

#### Step 1: 创建目录结构

```bash
mkdir -p Modules/YourModule/Classes
mkdir -p Modules/YourModule/Resources
touch Modules/YourModule/YourModule.podspec
```

#### Step 2: 编写 podspec 文件

```ruby
Pod::Spec.new do |spec|
  spec.name         = "YourModule"
  spec.version      = "1.0.0"
  spec.summary      = "Your awesome module description"
  spec.description  = "Detailed description of your module"
  spec.author       = { "Your Name" => "email@example.com" }
  
  spec.ios.deployment_target = "13.0"
  spec.swift_version = "5.0"
  
  spec.source_files = "Classes/**/*.swift"
  spec.resources = "Resources/**/*"
  
  # 只依赖基础模块，避免循环依赖
  spec.dependency "IMBaseModule"
end
```

#### Step 3: 实现 ModuleEntry

```swift
import IMBaseModule

@objc(YourModuleModuleEntry)
public class ModuleEntry: NSObject, ModuleProtocol {
    
    public static func createViewController() -> UIViewController? {
        return YourViewController()
    }
    
    public static func moduleTitle() -> String {
        return "Your Module"
    }
}
```

#### Step 4: 在 Podfile 中添加依赖

```ruby
pod 'YourModule', :path => './Modules/YourModule'
```

#### Step 5: 执行 pod install

```bash
pod install
```

### 模块间通信

遵循以下最佳实践实现模块间的通信：

#### 1. 通知中心（事件广播）

```swift
// 发送通知
NotificationCenter.default.post(
    name: NSNotification.Name("MessageArrived"),
    object: nil,
    userInfo: ["message": "content"]
)

// 监听通知
NotificationCenter.default.addObserver(
    self,
    selector: #selector(handleMessage(_:)),
    name: NSNotification.Name("MessageArrived"),
    object: nil
)

@objc func handleMessage(_ notification: NSNotification) {
    if let userInfo = notification.userInfo as? [String: Any] {
        // 处理消息
    }
}
```

#### 2. 路由系统（页面跳转）

```swift
// 定义路由协议
protocol RouteProtocol {
    static func navigate(to destination: String, params: [String: Any]?)
}

// 在模块中使用
if let router = UIApplication.shared.delegate as? RouteProtocol {
    router.navigate(to: "chat", params: ["userId": "123"])
}
```

#### 3. 共享服务（通过基础模块）

在 IMBaseModule 中定义共享服务协议，各模块实现具体服务。

## 技术栈

| 技术 | 版本 | 说明 |
|-----|------|------|
| **Swift** | 5.0+ | 编程语言 |
| **iOS** | 13.0+ | 最低部署目标 |
| **CocoaPods** | - | 依赖管理工具 |
| **UIKit** | - | UI 框架 |
| **SnapKit** | ~5.0 | 自动布局库 |

## 优势

✅ **模块独立** - 每个模块可以独立开发、测试和发布  
✅ **按需集成** - 可以根据需要选择集成哪些模块  
✅ **团队协作** - 不同团队可以并行开发不同的模块  
✅ **版本管理** - 每个模块有独立的版本控制  
✅ **代码复用** - 基础模块可以被多个项目复用  
✅ **灵活扩展** - 新模块可以轻松集成，无需修改主应用代码  
✅ **优雅降级** - 缺少模块时应用照常运行

## 注意事项

⚠️ **模块命名** - 确保模块名称唯一，避免名称冲突  
⚠️ **依赖管理** - 避免模块间的循环依赖，所有模块只应依赖 IMBaseModule  
⚠️ **接口稳定** - IMBaseModule 的公共接口要保持稳定兼容性  
⚠️ **测试覆盖** - 每个模块都应该有完整的单元测试  
⚠️ **文档完整** - 每个模块应包含明确的使用文档和示例

## 扩展建议

### 短期建议
- [ ] 完善每个模块的单元测试
- [ ] 添加集成测试用例
- [ ] 编写各模块的详细文档
- [ ] 实现完整的错误处理机制

### 长期建议
- [ ] 集成专业的路由框架（如 MGJRouter）
- [ ] 实现配置中心，统一管理各模块配置
- [ ] 添加模块加载性能监控和分析
- [ ] 支持模块的热更新能力
- [ ] 实现 AB 测试框架
- [ ] 添加埋点和数据上报系统

## 常见问题

### Q: 如何在模块中使用第三方库？
A: 在模块的 podspec 中添加依赖即可，例如：
```ruby
spec.dependency "Alamofire"
```

### Q: 模块间如何共享数据？
A: 推荐使用通知中心或实现共享服务协议，避免直接依赖。

### Q: 如何调试单个模块？
A: 可以创建单独的 Podfile 为模块创建独立的 workspace 进行调试。

### Q: 如何处理模块的版本兼容性？
A: 在 podspec 中明确指定最低版本要求，使用语义化版本号。
## 作者

- RensenPi

## 贡献

欢迎提交 Issue 和 Pull Request！请遵循以下步骤：

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 开启 Pull Request

## 相关资源

- [CocoaPods 官方文档](https://cocoapods.org/)
- [Swift 语言指南](https://swift.org/documentation/)
- [iOS 应用架构](https://developer.apple.com/design/)
- [iOS 组件化相关文章]()