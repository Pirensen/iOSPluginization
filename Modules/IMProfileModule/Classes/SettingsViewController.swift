import UIKit
import IMBaseModule
import SnapKit

class SettingsViewController: BaseViewController {
    
    private let settingsTableView = UITableView(frame: .zero, style: .grouped)
    
    private let settingsSections = [
        SettingsSection(title: "通用", items: [
            SettingsItem(title: "语言", subtitle: "简体中文", icon: "globe"),
            SettingsItem(title: "字体大小", subtitle: "标准", icon: "textformat.size"),
            SettingsItem(title: "主题", subtitle: "跟随系统", icon: "paintbrush")
        ]),
        SettingsSection(title: "通知", items: [
            SettingsItem(title: "推送通知", subtitle: "已开启", icon: "bell"),
            SettingsItem(title: "消息提醒", subtitle: "声音+振动", icon: "speaker.wave.2"),
            SettingsItem(title: "勿扰模式", subtitle: "22:00-08:00", icon: "moon")
        ]),
        SettingsSection(title: "隐私与安全", items: [
            SettingsItem(title: "隐私设置", subtitle: "", icon: "lock.shield"),
            SettingsItem(title: "黑名单", subtitle: "", icon: "person.slash"),
            SettingsItem(title: "数据与存储", subtitle: "", icon: "internaldrive")
        ]),
        SettingsSection(title: "其他", items: [
            SettingsItem(title: "清除缓存", subtitle: "125.6 MB", icon: "trash"),
            SettingsItem(title: "意见反馈", subtitle: "", icon: "exclamationmark.bubble"),
            SettingsItem(title: "帮助中心", subtitle: "", icon: "questionmark.circle")
        ])
    ]
    
    override func setupUI() {
        super.setupUI()
        
        title = "设置"
        view.backgroundColor = .systemGroupedBackground
        
        settingsTableView.delegate = self
        settingsTableView.dataSource = self
        settingsTableView.register(UITableViewCell.self, forCellReuseIdentifier: "SettingsCell")
        settingsTableView.backgroundColor = .systemGroupedBackground
        settingsTableView.separatorStyle = .singleLine
        
        view.addSubview(settingsTableView)
    }
    
    override func setupConstraints() {
        settingsTableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

// MARK: - Data Models
struct SettingsSection {
    let title: String
    let items: [SettingsItem]
}

struct SettingsItem {
    let title: String
    let subtitle: String
    let icon: String
}

// MARK: - TableView DataSource & Delegate
extension SettingsViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return settingsSections.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return settingsSections[section].items.count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return settingsSections[section].title
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SettingsCell", for: indexPath)
        let item = settingsSections[indexPath.section].items[indexPath.row]
        
        cell.textLabel?.text = item.title
        cell.detailTextLabel?.text = item.subtitle.isEmpty ? nil : item.subtitle
        cell.imageView?.image = UIImage(systemName: item.icon)
        cell.imageView?.tintColor = .systemBlue
        cell.accessoryType = .disclosureIndicator
        
        // 设置cell样式
        cell.textLabel?.textColor = .label
        cell.detailTextLabel?.textColor = .secondaryLabel
        
        // 特殊处理清除缓存
        if item.title == "清除缓存" {
            cell.textLabel?.textColor = .systemRed
            cell.imageView?.tintColor = .systemRed
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let item = settingsSections[indexPath.section].items[indexPath.row]
        
        // 根据不同设置项执行不同操作
        switch item.title {
        case "清除缓存":
            showClearCacheAlert()
        case "意见反馈":
            showFeedbackAlert()
        case "帮助中心":
            showHelpAlert()
        default:
            showSettingAlert(for: item.title)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
}

// MARK: - Alert Methods
extension SettingsViewController {
    
    private func showClearCacheAlert() {
        let alert = UIAlertController(title: "清除缓存", message: "确定要清除应用缓存吗？这将删除临时文件和图片缓存。", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "取消", style: .cancel))
        alert.addAction(UIAlertAction(title: "清除", style: .destructive) { _ in
            // 这里可以添加清除缓存的逻辑
            self.showSuccessAlert(message: "缓存已清除")
        })
        
        present(alert, animated: true)
    }
    
    private func showFeedbackAlert() {
        let alert = UIAlertController(title: "意见反馈", message: "感谢您的反馈！请通过以下方式联系我们：\n\n邮箱：feedback@immodule.com\n微信：IMModule_Support", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
    
    private func showHelpAlert() {
        let alert = UIAlertController(title: "帮助中心", message: "如需帮助，请访问我们的帮助中心：\n\nwww.immodule.com/help\n\n或联系客服微信：IMModule_Help", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
    
    private func showSettingAlert(for title: String) {
        let alert = UIAlertController(title: title, message: "此功能正在开发中，敬请期待！", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
    
    private func showSuccessAlert(message: String) {
        let alert = UIAlertController(title: "成功", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
}