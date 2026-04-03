import UIKit

// 自定义TabBar项目数据模型
struct CustomTabBarItem {
    let title: String
    let normalImage: UIImage?
    let selectedImage: UIImage?
    let tag: Int
    
    init(title: String, normalImageName: String, selectedImageName: String? = nil, tag: Int) {
        self.title = title
        self.normalImage = UIImage(systemName: normalImageName)
        self.selectedImage = UIImage(systemName: selectedImageName ?? normalImageName)
        self.tag = tag
    }
}

// 自定义TabBar按钮
class CustomTabBarButton: UIButton {
    
    private let iconImageView = UIImageView()
    private let titleLab = UILabel()
    private let badgeLabel = UILabel()
    
    var tabBarItem: CustomTabBarItem? {
        didSet {
            updateUI()
        }
    }
    
    var badgeCount: Int = 0 {
        didSet {
            updateBadge()
        }
    }
    
    override var isSelected: Bool {
        didSet {
            updateSelectedState()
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
        // 图标设置
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(iconImageView)
        
        // 标题设置
        titleLab.font = UIFont.systemFont(ofSize: 10)
        titleLab.textAlignment = .center
        titleLab.translatesAutoresizingMaskIntoConstraints = false
        addSubview(titleLab)
        
        // 角标设置
        badgeLabel.backgroundColor = .systemRed
        badgeLabel.textColor = .white
        badgeLabel.font = UIFont.systemFont(ofSize: 9)
        badgeLabel.textAlignment = .center
        badgeLabel.layer.cornerRadius = 8
        badgeLabel.clipsToBounds = true
        badgeLabel.isHidden = true
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(badgeLabel)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // 图标约束
            iconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconImageView.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            iconImageView.widthAnchor.constraint(equalToConstant: 24),
            iconImageView.heightAnchor.constraint(equalToConstant: 24),
            
            // 标题约束
            titleLab.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLab.topAnchor.constraint(equalTo: iconImageView.bottomAnchor, constant: 2),
            titleLab.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 4),
            titleLab.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -4),
            
            // 角标约束
            badgeLabel.centerXAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: -2),
            badgeLabel.centerYAnchor.constraint(equalTo: iconImageView.topAnchor, constant: 2),
            badgeLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 16),
            badgeLabel.heightAnchor.constraint(equalToConstant: 16)
        ])
    }
    
    private func updateUI() {
        guard let item = tabBarItem else { return }
        
        iconImageView.image = isSelected ? item.selectedImage : item.normalImage
        titleLab.text = item.title
        tag = item.tag
        
        updateSelectedState()
    }
    
    private func updateSelectedState() {
        // 使用更接近微信的颜色
        let normalColor = UIColor.systemGray2
        let selectedColor = UIColor.systemGreen // 微信绿色
        
        iconImageView.tintColor = isSelected ? selectedColor : normalColor
        titleLab.textColor = isSelected ? selectedColor : normalColor
        
        // 更新图标
        if let item = tabBarItem {
            iconImageView.image = isSelected ? item.selectedImage : item.normalImage
        }
        
        // 添加选中状态的微动画
        if isSelected {
            UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5, options: [], animations: {
                self.iconImageView.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            }) { _ in
                UIView.animate(withDuration: 0.1) {
                    self.iconImageView.transform = CGAffineTransform.identity
                }
            }
        }
    }
    
    private func updateBadge() {
        if badgeCount > 0 {
            badgeLabel.isHidden = false
            if badgeCount > 99 {
                badgeLabel.text = "99+"
            } else {
                badgeLabel.text = "\(badgeCount)"
            }
        } else {
            badgeLabel.isHidden = true
        }
    }
}
