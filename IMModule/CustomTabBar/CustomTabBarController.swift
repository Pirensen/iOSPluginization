import UIKit

class CustomTabBarController: UIViewController {
    
    // MARK: - Properties
    
    private let customTabBar = CustomTabBarView()
    private let containerView = UIView()
    
    private var viewControllers: [UIViewController] = []
    private var currentViewController: UIViewController?
    
    var selectedIndex: Int = 0 {
        didSet {
            if selectedIndex != oldValue {
                switchToViewController(at: selectedIndex)
                customTabBar.selectedIndex = selectedIndex
            }
        }
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTabBar()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateTabBarHeight()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        // 容器视图
        containerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(containerView)
        
        // 自定义TabBar
        customTabBar.delegate = self
        customTabBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(customTabBar)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // 容器视图约束
            containerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: customTabBar.topAnchor),
            
            // TabBar约束 - 左右顶满
            customTabBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            customTabBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            customTabBar.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupTabBar() {
        // 创建TabBar项目
        let tabBarItems = [
            CustomTabBarItem(title: "主页", normalImageName: "house", selectedImageName: "house.fill", tag: 0),
            CustomTabBarItem(title: "聊天", normalImageName: "message", selectedImageName: "message.fill", tag: 1),
            CustomTabBarItem(title: "社区", normalImageName: "person.3", selectedImageName: "person.3.fill", tag: 2),
            CustomTabBarItem(title: "我的", normalImageName: "person", selectedImageName: "person.fill", tag: 3)
        ]
        
        customTabBar.tabBarItems = tabBarItems
    }
    
    private func updateTabBarHeight() {
        // 计算TabBar高度：内容高度 + 底部安全区域
        let tabBarContentHeight: CGFloat = 49 // 标准TabBar内容高度
        let bottomSafeArea = view.safeAreaInsets.bottom
        
        // 如果有底部安全区域（如iPhone X系列），TabBar会自动延伸到底部
        // 如果没有底部安全区域，需要确保TabBar有足够的高度
        let totalHeight = tabBarContentHeight + max(bottomSafeArea, 0)
        
        customTabBar.setTabBarHeight(tabBarContentHeight)
    }
    
    // MARK: - Public Methods
    
    func setViewControllers(_ viewControllers: [UIViewController]) {
        // 移除旧的视图控制器
        self.viewControllers.forEach { vc in
            vc.willMove(toParent: nil)
            vc.view.removeFromSuperview()
            vc.removeFromParent()
        }
        
        // 设置新的视图控制器
        self.viewControllers = viewControllers
        
        // 添加所有视图控制器为子控制器
        viewControllers.forEach { vc in
            addChild(vc)
            vc.didMove(toParent: self)
        }
        
        // 显示第一个视图控制器
        if !viewControllers.isEmpty {
            selectedIndex = 0
        }
    }
    
    func setBadgeCount(_ count: Int, for index: Int) {
        customTabBar.setBadgeCount(count, for: index)
    }
    
    // MARK: - Private Methods
    
    private func switchToViewController(at index: Int) {
        guard index < viewControllers.count else { return }
        
        let newViewController = viewControllers[index]
        
        // 隐藏当前视图控制器
        currentViewController?.view.removeFromSuperview()
        
        // 显示新的视图控制器
        newViewController.view.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(newViewController.view)
        
        NSLayoutConstraint.activate([
            newViewController.view.topAnchor.constraint(equalTo: containerView.topAnchor),
            newViewController.view.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            newViewController.view.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            newViewController.view.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
        
        currentViewController = newViewController
        
        // 添加切换动画
        addSwitchAnimation(to: newViewController.view)
    }
    
    private func addSwitchAnimation(to view: UIView) {
        view.alpha = 0
        UIView.animate(withDuration: 0.2) {
            view.alpha = 1
        }
    }
}

// MARK: - CustomTabBarDelegate

extension CustomTabBarController: CustomTabBarDelegate {
    func customTabBar(_ tabBar: CustomTabBarView, didSelectItemAt index: Int) {
        selectedIndex = index
    }
}