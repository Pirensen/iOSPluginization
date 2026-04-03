import UIKit
import IMBaseModule

class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
    }
    
    private func setupTabBar() {
        var controllers: [UIViewController] = []
        
        // 主页模块 - 必需模块
        if let homeVC = ModuleManager.shared.createViewController(for: .home) {
            homeVC.tabBarItem = UITabBarItem(title: "主页", image: UIImage(systemName: "house"), tag: 0)
            controllers.append(homeVC)
        }
        
        // 聊天模块 - 必需模块
        if let chatVC = ModuleManager.shared.createViewController(for: .chat) {
            chatVC.tabBarItem = UITabBarItem(title: "聊天", image: UIImage(systemName: "message"), tag: 1)
            controllers.append(chatVC)
        }
        
        // 社区模块 - 必需模块
        if let communityVC = ModuleManager.shared.createViewController(for: .community) {
            communityVC.tabBarItem = UITabBarItem(title: "社区", image: UIImage(systemName: "person.3"), tag: 2)
            controllers.append(communityVC)
        }
        
        // 我的模块 - 可选模块
        if let profileVC = ModuleManager.shared.createViewController(for: .profile) {
            profileVC.tabBarItem = UITabBarItem(title: "我的", image: UIImage(systemName: "person"), tag: 3)
            controllers.append(profileVC)
        }
        
        viewControllers = controllers
        
        // 设置默认选中第一个tab
        selectedIndex = 0
    }
}