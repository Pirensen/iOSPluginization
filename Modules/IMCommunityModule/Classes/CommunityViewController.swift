import UIKit
import IMBaseModule
import SnapKit

class CommunityViewController: BaseViewController {
    
    private let titleLabel = UILabel()
    private let postsCollectionView: UICollectionView
    
    private let mockPosts = [
        ("用户A", "今天天气真好，适合出门走走！", "2小时前"),
        ("用户B", "分享一个好用的开发工具", "4小时前"),
        ("用户C", "周末去爬山了，风景很美", "6小时前"),
        ("用户D", "推荐一家不错的餐厅", "1天前"),
        ("用户E", "学习Swift的心得体会", "2天前"),
        ("用户F", "旅行照片分享", "3天前")
    ]
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 40, height: 120)
        layout.minimumLineSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 10, left: 20, bottom: 10, right: 20)
        
        postsCollectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func setupUI() {
        super.setupUI()
        
        title = "社区"
        
        titleLabel.text = "社区动态"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel.textAlignment = .center
        titleLabel.textColor = .label
        
        postsCollectionView.delegate = self
        postsCollectionView.dataSource = self
        postsCollectionView.register(PostCell.self, forCellWithReuseIdentifier: "PostCell")
        postsCollectionView.backgroundColor = .systemBackground
        
        view.addSubview(titleLabel)
        view.addSubview(postsCollectionView)
    }
    
    override func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
        }
        
        postsCollectionView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.leading.trailing.bottom.equalToSuperview()
        }
    }
}

extension CommunityViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return mockPosts.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PostCell", for: indexPath) as! PostCell
        let post = mockPosts[indexPath.item]
        cell.configure(username: post.0, content: post.1, time: post.2)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let post = mockPosts[indexPath.item]
        
        let alert = UIAlertController(title: "帖子详情", message: "\(post.0): \(post.1)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
}

class PostCell: UICollectionViewCell {
    
    private let usernameLabel = UILabel()
    private let contentLabel = UILabel()
    private let timeLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .secondarySystemBackground
        layer.cornerRadius = 8
        
        usernameLabel.font = UIFont.boldSystemFont(ofSize: 16)
        usernameLabel.textColor = .label
        
        contentLabel.font = UIFont.systemFont(ofSize: 14)
        contentLabel.textColor = .secondaryLabel
        contentLabel.numberOfLines = 2
        
        timeLabel.font = UIFont.systemFont(ofSize: 12)
        timeLabel.textColor = .tertiaryLabel
        
        addSubview(usernameLabel)
        addSubview(contentLabel)
        addSubview(timeLabel)
        
        usernameLabel.snp.makeConstraints { make in
            make.top.leading.equalToSuperview().offset(12)
            make.trailing.equalToSuperview().offset(-12)
        }
        
        contentLabel.snp.makeConstraints { make in
            make.top.equalTo(usernameLabel.snp.bottom).offset(8)
            make.leading.trailing.equalTo(usernameLabel)
        }
        
        timeLabel.snp.makeConstraints { make in
            make.bottom.trailing.equalToSuperview().offset(-12)
        }
    }
    
    func configure(username: String, content: String, time: String) {
        usernameLabel.text = username
        contentLabel.text = content
        timeLabel.text = time
    }
}