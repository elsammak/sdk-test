require 'fileutils'
require 'tmpdir'

# FocalSDK.xcframework is not committed to this repo — it ships as a GitHub
# release asset. Fetch and vendor it here so consumers only need
# `flutter pub add focal_fingerprint_sdk`; nothing goes in their Podfile.
#
# NOTE: `prepare_command` cannot do this — CocoaPods skips it for `:path` pods,
# and Flutter always integrates plugins by path.
#
# Vendored under Frameworks/<version>/ so bumping the version below invalidates
# the cached download instead of silently reusing a stale one.
focal_sdk_version = '1.1.4'
vendor_dir        = File.join(__dir__, 'Frameworks', focal_sdk_version)
xcframework       = File.join(vendor_dir, 'FocalSDK.xcframework')

unless File.directory?(xcframework)
  url = 'https://github.com/elsammak/sdk-test/releases/download/' \
        "ios%2Fv#{focal_sdk_version}/FocalSDK.xcframework.zip"
  Pod::UI.puts "Downloading FocalSDK #{focal_sdk_version}..." if defined?(Pod::UI)
  FileUtils.mkdir_p(vendor_dir)
  Dir.mktmpdir do |tmp|
    zip = File.join(tmp, 'FocalSDK.xcframework.zip')
    raise "FocalSDK download failed: #{url}" unless system('curl', '-fsSL', '-o', zip, url)
    raise 'FocalSDK unzip failed' unless system('unzip', '-qo', zip, '-d', vendor_dir)
  end
end

Pod::Spec.new do |s|
  s.name             = 'focal_fingerprint_sdk'
  # Keep in sync with `version:` in ../pubspec.yaml. This is the *plugin*
  # version and is independent of focal_sdk_version (the native iOS SDK) above.
  s.version          = '1.1.1'
  s.summary          = 'A Flutter plugin for fingerprint authentication.'
  s.description      = 'This plugin integrates the FocalSDK for fingerprint authentication.'
  s.homepage         = 'https://focalsupport.zendesk.com/hc/en-us/articles/22892426947997-Integration-Manual-Device-Fingerprinting'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Mohammed Elsammak' => 'elsammak.m@mozn.sa' }
  s.source           = { :git => 'https://github.com/elsammak/sdk-test.git', :tag => "flutter/v#{s.version}" }

  s.ios.deployment_target = '15.0'

  # Sources live in the Swift package dir so SPM and CocoaPods share one copy.
  s.source_files    = 'focal_fingerprint_sdk/Sources/focal_fingerprint_sdk/**/*.swift'
  s.resource_bundles = {
    'focal_fingerprint_sdk_privacy' => [
      'focal_fingerprint_sdk/Sources/focal_fingerprint_sdk/Resources/PrivacyInfo.xcprivacy'
    ]
  }
  s.vendored_frameworks = "Frameworks/#{focal_sdk_version}/FocalSDK.xcframework"

  s.dependency 'Flutter'
  s.dependency 'SwiftProtobuf', '~> 1.28'

  # Deliberately NOT setting EXCLUDED_ARCHS[sdk=iphonesimulator*] = 'x86_64'.
  # The xcframework ships a fat ios-arm64_x86_64-simulator slice, and
  # `flutter build ios --simulator` builds ARCHS = "arm64 x86_64" — excluding
  # x86_64 makes that build fail to link Pods_Runner.
end
