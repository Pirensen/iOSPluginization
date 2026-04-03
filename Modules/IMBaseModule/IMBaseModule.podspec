Pod::Spec.new do |spec|
  spec.name         = "IMBaseModule"
  spec.version      = "1.0.0"
  spec.summary      = "IM应用基础模块"
  spec.description  = "提供模块管理、路由、基础UI组件等功能"
  spec.homepage     = "https://github.com/yourcompany/IMBaseModule"
  spec.license      = { :type => "MIT" }
  spec.author       = { "Your Name" => "your.email@example.com" }
  spec.platform     = :ios, "13.0"
  spec.source       = { :path => "." }
  spec.source_files = "Classes/**/*"
  spec.swift_version = "5.0"
  
  spec.dependency "SnapKit", "~> 5.0"
end