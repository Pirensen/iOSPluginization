import UIKit
import IMBaseModule

@objc(IMProfileModuleModuleEntry)
public class ModuleEntry: NSObject, ModuleProtocol {
    
    public static func createViewController() -> UIViewController? {
        return ProfileViewController()
    }
}