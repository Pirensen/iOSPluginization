import UIKit
import IMBaseModule
import SnapKit

class ChatViewController: BaseViewController {
    
    private let titleLabel = UILabel()
    private let chatListTableView = UITableView()
    
    private let mockChats = [
        ("张三", "你好，最近怎么样？", "10:30"),
        ("李四", "今天天气不错", "09:15"),
        ("王五", "周末一起出去玩吧", "昨天"),
        ("赵六", "工作进展如何？", "昨天")
    ]
    
    override func setupUI() {
        super.setupUI()
        
        title = "聊天"
        
        titleLabel.text = "消息列表"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel.textAlignment = .center
        titleLabel.textColor = .label
        
        chatListTableView.delegate = self
        chatListTableView.dataSource = self
        chatListTableView.register(UITableViewCell.self, forCellReuseIdentifier: "ChatCell")
        chatListTableView.backgroundColor = .systemBackground
        
        view.addSubview(titleLabel)
        view.addSubview(chatListTableView)
    }
    
    override func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
        }
        
        chatListTableView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.leading.trailing.bottom.equalToSuperview()
        }
    }
}

extension ChatViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return mockChats.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ChatCell", for: indexPath)
        let chat = mockChats[indexPath.row]
        
        cell.textLabel?.text = chat.0
        cell.detailTextLabel?.text = chat.1
        cell.accessoryType = .disclosureIndicator
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let chat = mockChats[indexPath.row]
        
        let alert = UIAlertController(title: "聊天", message: "打开与 \(chat.0) 的聊天", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
}