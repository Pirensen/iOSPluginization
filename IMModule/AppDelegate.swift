import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        window = UIWindow(frame: UIScreen.main.bounds)
        
        // 使用自定义TabBar控制器
        let customTabBarController = CustomTabBarController()
        
        // 创建各个页面的视图控制器
        let viewControllers = createViewControllers()
        customTabBarController.setViewControllers(viewControllers)
        
        // 设置一些角标示例
        customTabBarController.setBadgeCount(5, for: 1) // 聊天有5条未读消息
        customTabBarController.setBadgeCount(2, for: 2) // 社区有2条新动态
        
        window?.rootViewController = customTabBarController
        window?.makeKeyAndVisible()
        
        return true
    }
    
    private func createViewControllers() -> [UIViewController] {
        // 主页
        let homeVC = createViewController(
            title: "主页",
            backgroundColor: .systemBackground,
            content: "欢迎来到主页\n\n这里是自定义TabBar的主页模块\n支持角标、动画等功能"
        )
        
        // 聊天
        let chatVC = createViewController(
            title: "聊天",
            backgroundColor: .systemBackground,
            content: "聊天列表\n\n• 支持未读消息角标\n• 流畅的切换动画\n• 类似微信的设计风格"
        )
        
        // 社区
        let communityVC = createViewController(
            title: "社区",
            backgroundColor: .systemBackground,
            content: "社区动态\n\n• 自定义TabBar样式\n• 底部左右顶满设计\n• 完美适配各种屏幕"
        )
        
        // 我的
        let profileVC = createViewController(
            title: "我的",
            backgroundColor: .systemBackground,
            content: "个人中心\n\n• 优雅的视觉效果\n• 支持深色模式\n• 原生般的体验"
        )
        
        return [homeVC, chatVC, communityVC, profileVC]
    }
    
    private func createViewController(title: String, backgroundColor: UIColor, content: String) -> UIViewController {
        let vc = UIViewController()
        vc.view.backgroundColor = backgroundColor
        vc.title = title
        
        // 添加内容标签
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.textAlignment = .center
        titleLabel.textColor = .label
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let contentLabel = UILabel()
        contentLabel.text = content
        contentLabel.font = UIFont.systemFont(ofSize: 16)
        contentLabel.textAlignment = .center
        contentLabel.textColor = .secondaryLabel
        contentLabel.numberOfLines = 0
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
        
        vc.view.addSubview(titleLabel)
        vc.view.addSubview(contentLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: vc.view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: vc.view.centerYAnchor, constant: -50),
            titleLabel.leadingAnchor.constraint(greaterThanOrEqualTo: vc.view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: vc.view.trailingAnchor, constant: -20),
            
            contentLabel.centerXAnchor.constraint(equalTo: vc.view.centerXAnchor),
            contentLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            contentLabel.leadingAnchor.constraint(equalTo: vc.view.leadingAnchor, constant: 40),
            contentLabel.trailingAnchor.constraint(equalTo: vc.view.trailingAnchor, constant: -40)
        ])
        
        return vc
    }
}