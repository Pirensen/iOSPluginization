Pod::Spec.new do |spec|
  spec.name         = "IMChatModule"
  spec.version      = "1.0.0"
  spec.summary      = "IM应用聊天模块"
  spec.description  = "提供聊天功能"
  spec.homepage     = "https://github.com/yourcompany/IMChatModule"
  spec.license      = { :type => "MIT" }
  spec.author       = { "Your Name" => "your.email@example.com" }
  spec.platform     = :ios, "13.0"
  spec.source       = { :path => "." }
  spec.source_files = "Classes/**/*"
  spec.swift_version = "5.0"
  
  spec.dependency "IMBaseModule"
end