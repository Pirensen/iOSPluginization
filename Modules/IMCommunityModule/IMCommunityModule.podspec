Pod::Spec.new do |spec|
  spec.name         = "IMCommunityModule"
  spec.version      = "1.0.0"
  spec.summary      = "IM应用社区模块"
  spec.description  = "提供社区功能"
  spec.homepage     = "https://github.com/yourcompany/IMCommunityModule"
  spec.license      = { :type => "MIT" }
  spec.author       = { "Your Name" => "your.email@example.com" }
  spec.platform     = :ios, "13.0"
  spec.source       = { :path => "." }
  spec.source_files = "Classes/**/*"
  spec.swift_version = "5.0"
  
  spec.dependency "IMBaseModule"
end