Pod::Spec.new do |s|
  s.name             = 'focal_fingerprint_sdk'
  s.version          = '1.0.0'
  s.summary          = 'A Flutter plugin for fingerprint authentication.'
  s.description      = 'This plugin integrates the FocalSDK for fingerprint authentication.'
  s.homepage         = 'https://focalsupport.zendesk.com/hc/en-us/articles/22892426947997-Integration-Manual-Device-Fingerprinting'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Mohammed Elsammak' => 'elsammak.m@mozn.sa' }
  s.source           = { :git => 'https://github.com/your-repo.git', :tag => s.version.to_s }
  s.ios.deployment_target = '15.0'
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'

  # Declare dependencies needed for this SDK
  s.dependency 'FocalSDK', '1.1.4'
  s.dependency 'SwiftProtobuf', '~> 1.28'
end
