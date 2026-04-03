import UIKit
import IMBaseModule

@objc(IMCommunityModuleModuleEntry)
public class ModuleEntry: NSObject, ModuleProtocol {
    
    public static func createViewController() -> UIViewController? {
        return CommunityViewController()
    }
}