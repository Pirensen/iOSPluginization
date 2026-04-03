import UIKit
import IMBaseModule

@objc(IMChatModuleModuleEntry)
public class ModuleEntry: NSObject, ModuleProtocol {
    
    public static func createViewController() -> UIViewController? {
        return ChatViewController()
    }
}