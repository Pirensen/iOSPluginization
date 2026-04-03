import UIKit
import IMBaseModule
import SnapKit

class ProfileViewController: BaseViewController {
    
    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let settingsTableView = UITableView()
    
    private let settingsItems = [
        ("个人信息", "person.circle"),
        ("账号设置", "gearshape"),
        ("隐私设置", "lock.shield"),
        ("通知设置", "bell"),
        ("版本", "info.circle"),
        ("设置", "gearshape.2"),
        ("关于我们", "info.circle"),
        ("退出登录", "rectangle.portrait.and.arrow.right")
    ]
    
    override func setupUI() {
        super.setupUI()
        
        title = "我的"
        
        // 头像
        avatarImageView.image = UIImage(systemName: "person.circle.fill")
        avatarImageView.tintColor = .systemBlue
        avatarImageView.contentMode = .scaleAspectFit
        
        // 用户名
        nameLabel.text = "用户名"
        nameLabel.font = UIFont.boldSystemFont(ofSize: 20)
        nameLabel.textAlignment = .center
        nameLabel.textColor = .label
        
        // 设置列表
        settingsTableView.delegate = self
        settingsTableView.dataSource = self
        settingsTableView.register(UITableViewCell.self, forCellReuseIdentifier: "SettingCell")
        settingsTableView.backgroundColor = .systemBackground
        settingsTableView.separatorStyle = .singleLine
        
        view.addSubview(avatarImageView)
        view.addSubview(nameLabel)
        view.addSubview(settingsTableView)
    }
    
    override func setupConstraints() {
        avatarImageView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.width.height.equalTo(80)
        }
        
        nameLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(avatarImageView.snp.bottom).offset(16)
        }
        
        settingsTableView.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(40)
            make.leading.trailing.bottom.equalToSuperview()
        }
    }
}

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return settingsItems.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SettingCell", for: indexPath)
        let item = settingsItems[indexPath.row]
        
        cell.textLabel?.text = item.0
        cell.imageView?.image = UIImage(systemName: item.1)
        cell.accessoryType = .disclosureIndicator
        
        // 退出登录使用红色
        if indexPath.row == settingsItems.count - 1 {
            cell.textLabel?.textColor = .systemRed
            cell.imageView?.tintColor = .systemRed
        } else {
            cell.textLabel?.textColor = .label
            cell.imageView?.tintColor = .systemBlue
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let item = settingsItems[indexPath.row]
        
        switch item.0 {
        case "版本":
            let versionVC = VersionViewController()
            navigationController?.pushViewController(versionVC, animated: true)
        case "设置":
            let settingsVC = SettingsViewController()
            navigationController?.pushViewController(settingsVC, animated: true)
        default:
            let alert = UIAlertController(title: item.0, message: "点击了 \(item.0)", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "确定", style: .default))
            present(alert, animated: true)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
}
