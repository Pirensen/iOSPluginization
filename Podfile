# Uncomment the next line to define a global platform for your project
platform :ios, '13.0'

target 'IMModule' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # 基础模块 - 必需
  pod 'IMBaseModule', :path => './Modules/IMBaseModule'
  
  # 功能模块 - 必需模块
  pod 'IMHomeModule', :path => './Modules/IMHomeModule'
  pod 'IMChatModule', :path => './Modules/IMChatModule'
  pod 'IMCommunityModule', :path => './Modules/IMCommunityModule'
  
  # 功能模块 - 可选模块（可以注释掉来测试插件化效果）
  pod 'IMProfileModule', :path => './Modules/IMProfileModule'
  
  # 第三方依赖
  pod 'SnapKit', '~> 5.0'

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
      # 解决沙盒权限问题
      config.build_settings['ENABLE_USER_SCRIPT_SANDBOXING'] = 'NO'
    end
  end
end