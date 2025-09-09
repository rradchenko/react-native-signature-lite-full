Pod::Spec.new do |s|
  s.name         = "react-native-signature-lite"
  s.version      = "1.1.0"
  s.summary      = "Lightweight signature capture for React Native >=0.79"
  s.license      = { :type => "MIT" }
  s.homepage     = "https://example.com/react-native-signature-lite"
  s.source       = { :git => "https://example.com/react-native-signature-lite.git", :tag => s.version.to_s }
  s.author       = { "RN" => "dev@example.com" }
  s.platform     = :ios, "12.0"
  s.source_files = "ios/*.{h,m}"
  s.dependency 'React-Core'
end
