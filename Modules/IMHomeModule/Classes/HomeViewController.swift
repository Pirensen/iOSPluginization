import UIKit
import IMBaseModule
import SnapKit

class HomeViewController: BaseViewController {
    
    private let titleLabel = UILabel()
    private let contentLabel = UILabel()
    
    override func setupUI() {
        super.setupUI()
        
        title = "主页"
        
        titleLabel.text = "欢迎来到主页"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titleLabel.textAlignment = .center
        titleLabel.textColor = .label
        
        contentLabel.text = "这里是主页模块的内容\n可以展示用户动态、推荐内容等"
        contentLabel.font = UIFont.systemFont(ofSize: 16)
        contentLabel.textAlignment = .center
        contentLabel.textColor = .secondaryLabel
        contentLabel.numberOfLines = 0
        
        view.addSubview(titleLabel)
        view.addSubview(contentLabel)
    }
    
    override func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide).offset(100)
        }
        
        contentLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(titleLabel.snp.bottom).offset(30)
            make.leading.trailing.equalToSuperview().inset(20)
        }
    }
}