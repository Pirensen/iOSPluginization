import UIKit

protocol CustomTabBarDelegate: AnyObject {
    func customTabBar(_ tabBar: CustomTabBarView, didSelectItemAt index: Int)
}

class CustomTabBarView: UIView {
    
    weak var delegate: CustomTabBarDelegate?
    
    private let stackView = UIStackView()
    private let topLineView = UIView()
    private var tabBarButtons: [CustomTabBarButton] = []
    
    var selectedIndex: Int = 0 {
        didSet {
            updateSelectedState()
        }
    }
    
    var tabBarItems: [CustomTabBarItem] = [] {
        didSet {
            setupTabBarButtons()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = UIColor.systemBackground
        
        // 顶部分割线 - 更细更淡，类似微信
        topLineView.backgroundColor = UIColor.separator.withAlphaComponent(0.2)
        topLineView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(topLineView)
        
        // 水平堆栈视图
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = 0
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)
        
        setupConstraints()
        setupShadow()
        
        // 添加背景模糊效果（可选）
        if #available(iOS 13.0, *) {
            setupBlurEffect()
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // 顶部分割线
            topLineView.topAnchor.constraint(equalTo: topAnchor),
            topLineView.leadingAnchor.constraint(equalTo: leadingAnchor),
            topLineView.trailingAnchor.constraint(equalTo: trailingAnchor),
            topLineView.heightAnchor.constraint(equalToConstant: 0.5),
            
            // 堆栈视图
            stackView.topAnchor.constraint(equalTo: topLineView.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func setupShadow() {
        // 添加更精细的阴影效果，类似微信
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: -0.5)
        layer.shadowOpacity = 0.05
        layer.shadowRadius = 2
        layer.masksToBounds = false
    }
    
    @available(iOS 13.0, *)
    private func setupBlurEffect() {
        // 可选：添加背景模糊效果
        let blurEffect = UIBlurEffect(style: .systemMaterial)
        let blurView = UIVisualEffectView(effect: blurEffect)
        blurView.translatesAutoresizingMaskIntoConstraints = false
        insertSubview(blurView, at: 0)
        
        NSLayoutConstraint.activate([
            blurView.topAnchor.constraint(equalTo: topAnchor),
            blurView.leadingAnchor.constraint(equalTo: leadingAnchor),
            blurView.trailingAnchor.constraint(equalTo: trailingAnchor),
            blurView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        backgroundColor = UIColor.clear
    }
    
    private func setupTabBarButtons() {
        // 清除现有按钮
        tabBarButtons.forEach { $0.removeFromSuperview() }
        tabBarButtons.removeAll()
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        // 创建新按钮
        for (index, item) in tabBarItems.enumerated() {
            let button = CustomTabBarButton()
            button.tabBarItem = item
            button.tag = index
            button.addTarget(self, action: #selector(tabBarButtonTapped(_:)), for: .touchUpInside)
            
            tabBarButtons.append(button)
            stackView.addArrangedSubview(button)
        }
        
        // 设置初始选中状态
        updateSelectedState()
    }
    
    @objc private func tabBarButtonTapped(_ sender: CustomTabBarButton) {
        let index = sender.tag
        selectedIndex = index
        delegate?.customTabBar(self, didSelectItemAt: index)
        
        // 添加点击动画
        addTapAnimation(to: sender)
    }
    
    private func updateSelectedState() {
        for (index, button) in tabBarButtons.enumerated() {
            button.isSelected = (index == selectedIndex)
        }
    }
    
    private func addTapAnimation(to button: UIButton) {
        UIView.animate(withDuration: 0.1, animations: {
            button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                button.transform = CGAffineTransform.identity
            }
        }
    }
    
    // MARK: - Public Methods
    
    func setBadgeCount(_ count: Int, for index: Int) {
        guard index < tabBarButtons.count else { return }
        tabBarButtons[index].badgeCount = count
    }
    
    func setTabBarHeight(_ height: CGFloat) {
        NSLayoutConstraint.activate([
            stackView.heightAnchor.constraint(equalToConstant: height)
        ])
    }
}