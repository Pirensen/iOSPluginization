import UIKit
import SnapKit

open class BaseViewController: UIViewController {
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
    }
    
    open func setupUI() {
        view.backgroundColor = .systemBackground
    }
    
    open func setupConstraints() {
        // 子类重写此方法来设置约束
    }
}