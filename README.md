# IMModule - iOS组件化架构项目

## 项目概述

IMModule是一个基于CocoaPods的iOS组件化架构项目，采用插件化设计，支持模块的动态加载和移除。

## 架构设计

### 项目结构
```
IMModule/
├── IMModule/                    # 壳工程
│   ├── AppDelegate.swift
│   ├── MainTabBarController.swift
│   └── ...
├── Modules/                     # 模块目录
│   ├── IMBaseModule/           # 基础模块（必需）
│   ├── IMHomeModule/           # 主页模块（必需）
│   ├── IMChatModule/           # 聊天模块（必需）
│   ├── IMCommunityModule/      # 社区模块（必需）
│   └── IMProfileModule/        # 我的模块（可选）
├── Podfile                     # 依赖配置
└── README.md
```

### 模块化特性

1. **插件化架构**: 每个功能模块都是独立的Pod，可以单独开发和测试
2. **动态加载**: 通过ModuleManager动态检测和加载可用模块
3. **优雅降级**: 当某个模块不存在时，应用不会崩溃，会自动跳过该模块
4. **松耦合**: 模块间通过协议通信，减少直接依赖

## 核心组件

### 1. IMBaseModule (基础模块)
- **ModuleManager**: 模块管理器，负责模块的注册和创建
- **ModuleProtocol**: 模块协议，所有功能模块必须实现
- **BaseViewController**: 基础视图控制器，提供通用功能

### 2. 功能模块
每个功能模块包含：
- **ModuleEntry**: 模块入口类，实现ModuleProtocol
- **ViewController**: 具体的功能实现
- **podspec**: Pod配置文件

## 使用方法

### 1. 安装依赖
```bash
cd IMModule
pod install
```

### 2. 打开项目
```bash
open IMModule.xcworkspace
```

### 3. 测试插件化效果
在`Podfile`中注释掉某个模块的依赖，例如：
```ruby
# pod 'IMProfileModule', :path => './Modules/IMProfileModule'
```
然后重新执行`pod install`，应用将自动适配，不会显示"我的"tab。

## 模块开发指南

### 创建新模块

1. **创建模块目录**
```bash
mkdir -p Modules/YourModule/Classes
```

2. **创建podspec文件**
```ruby
Pod::Spec.new do |spec|
  spec.name         = "YourModule"
  spec.version      = "1.0.0"
  spec.summary      = "Your module description"
  spec.dependency "IMBaseModule"
  # ... 其他配置
end
```

3. **实现ModuleEntry**
```swift
import IMBaseModule

@objc(YourModuleModuleEntry)
public class ModuleEntry: NSObject, ModuleProtocol {
    public static func createViewController() -> UIViewController? {
        return YourViewController()
    }
}
```

4. **在Podfile中添加依赖**
```ruby
pod 'YourModule', :path => './Modules/YourModule'
```

### 模块通信

模块间通信建议使用：
- **通知中心**: 用于广播事件
- **路由系统**: 用于页面跳转
- **共享服务**: 通过基础模块提供的服务

## 技术栈

- **语言**: Swift 5.0+
- **最低版本**: iOS 13.0+
- **依赖管理**: CocoaPods
- **UI框架**: UIKit + SnapKit

## 优势

1. **模块独立**: 每个模块可以独立开发、测试和发布
2. **按需集成**: 可以根据需要选择集成哪些模块
3. **团队协作**: 不同团队可以并行开发不同模块
4. **版本管理**: 每个模块有独立的版本控制
5. **代码复用**: 基础模块可以被多个项目复用

## 注意事项

1. **模块命名**: 确保模块名称唯一，避免冲突
2. **依赖管理**: 避免模块间的循环依赖
3. **接口稳定**: 基础模块的接口要保持稳定
4. **测试覆盖**: 每个模块都应该有完整的测试用例

## 扩展建议

1. **路由系统**: 可以集成更完善的路由框架
2. **配置中心**: 统一管理各模块的配置
3. **监控系统**: 添加模块加载和性能监控
4. **热更新**: 支持模块的热更新能力