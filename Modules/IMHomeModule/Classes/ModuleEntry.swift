import UIKit
import IMBaseModule

@objc(IMHomeModuleModuleEntry)
public class ModuleEntry: NSObject, ModuleProtocol {
    
    public static func createViewController() -> UIViewController? {
        return HomeViewController()
    }
}