import UIKit
import IMBaseModule
import SnapKit

class VersionViewController: BaseViewController {
    
    private let appIconImageView = UIImageView()
    private let appNameLabel = UILabel()
    private let versionLabel = UILabel()
    private let buildLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let copyrightLabel = UILabel()
    
    override func setupUI() {
        super.setupUI()
        
        title = "版本"
        view.backgroundColor = .systemBackground
        
        // 应用图标
        appIconImageView.image = UIImage(systemName: "app.fill")
        appIconImageView.tintColor = .systemBlue
        appIconImageView.contentMode = .scaleAspectFit
        appIconImageView.layer.cornerRadius = 20
        appIconImageView.clipsToBounds = true
        
        // 应用名称
        appNameLabel.text = "IMModule"
        appNameLabel.font = UIFont.boldSystemFont(ofSize: 24)
        appNameLabel.textAlignment = .center
        appNameLabel.textColor = .label
        
        // 版本号
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
        versionLabel.text = "版本 \(version)"
        versionLabel.font = UIFont.systemFont(ofSize: 18)
        versionLabel.textAlignment = .center
        versionLabel.textColor = .secondaryLabel
        
        // 构建号
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        buildLabel.text = "构建 \(build)"
        buildLabel.font = UIFont.systemFont(ofSize: 16)
        buildLabel.textAlignment = .center
        buildLabel.textColor = .tertiaryLabel
        
        // 应用描述
        descriptionLabel.text = "一个现代化的即时通讯应用，采用模块化架构设计，提供聊天、社区、个人中心等功能。"
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)
        descriptionLabel.textAlignment = .center
        descriptionLabel.textColor = .secondaryLabel
        descriptionLabel.numberOfLines = 0
        
        // 版权信息
        let currentYear = Calendar.current.component(.year, from: Date())
        copyrightLabel.text = "© \(currentYear) IMModule Team. All rights reserved."
        copyrightLabel.font = UIFont.systemFont(ofSize: 14)
        copyrightLabel.textAlignment = .center
        copyrightLabel.textColor = .tertiaryLabel
        
        view.addSubview(appIconImageView)
        view.addSubview(appNameLabel)
        view.addSubview(versionLabel)
        view.addSubview(buildLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(copyrightLabel)
    }
    
    override func setupConstraints() {
        appIconImageView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide).offset(60)
            make.width.height.equalTo(100)
        }
        
        appNameLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(appIconImageView.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        versionLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(appNameLabel.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        buildLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(versionLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        descriptionLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buildLabel.snp.bottom).offset(40)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        
        copyrightLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-40)
            make.leading.trailing.equalToSuperview().inset(20)
        }
    }
}