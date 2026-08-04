Pod::Spec.new do |s|
  s.name             = 'focal_fingerprint_sdk'
  s.version          = '1.1.4'
  s.summary          = 'A Flutter plugin for fingerprint authentication.'
  s.description      = 'This plugin integrates the FocalSDK for fingerprint authentication.'
  s.homepage         = 'https://focalsupport.zendesk.com/hc/en-us/articles/22892426947997-Integration-Manual-Device-Fingerprinting'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Mohammed Elsammak' => 'elsammak.m@mozn.sa' }
  s.source           = { :git => 'https://github.com/elsammak/sdk-test.git', :tag => 'flutter/v1.1.4' }

  s.ios.deployment_target = '15.0'
  s.source_files = 'Classes/**/*'
  s.vendored_frameworks = 'Frameworks/FocalSDK.xcframework'

  s.dependency 'Flutter'
  s.dependency 'SwiftProtobuf', '~> 1.28'
end