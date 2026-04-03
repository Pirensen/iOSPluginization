import UIKit

public enum ModuleType: String, CaseIterable {
    case home = "IMHomeModule"
    case chat = "IMChatModule"
    case community = "IMCommunityModule"
    case profile = "IMProfileModule"
}

public protocol ModuleProtocol {
    static func createViewController() -> UIViewController?
}

public class ModuleManager {
    public static let shared = ModuleManager()
    
    private var registeredModules: [ModuleType: ModuleProtocol.Type] = [:]
    
    private init() {
        registerAvailableModules()
    }
    
    private func registerAvailableModules() {
        // 动态注册可用的模块
        for moduleType in ModuleType.allCases {
            if let moduleClass = NSClassFromString("\(moduleType.rawValue).ModuleEntry") as? ModuleProtocol.Type {
                registeredModules[moduleType] = moduleClass
                print("✅ 成功注册模块: \(moduleType.rawValue)")
            } else {
                print("⚠️ 模块未找到: \(moduleType.rawValue)")
            }
        }
    }
    
    public func createViewController(for moduleType: ModuleType) -> UIViewController? {
        guard let moduleClass = registeredModules[moduleType] else {
            print("❌ 模块 \(moduleType.rawValue) 未注册")
            return nil
        }
        
        return moduleClass.createViewController()
    }
    
    public func isModuleAvailable(_ moduleType: ModuleType) -> Bool {
        return registeredModules[moduleType] != nil
    }
    
    public func getAvailableModules() -> [ModuleType] {
        return Array(registeredModules.keys)
    }
}