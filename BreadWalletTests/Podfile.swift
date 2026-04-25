// Uncomment the next line to define a global platform for your project
platform :ios, '13.0'

workspace 'BreadWallet'

target 'BreadWallet' do
    // Comment the next line if you don't want to use dynamic frameworks
    use_frameworks!

    // Pods for BreadWallet
    // Core dependencies - keep these
    pod 'Alamofire', '~> 5.4'  # For networking
    pod 'SwiftyJSON', '~> 5.0'  # For JSON parsing
    pod 'KeychainAccess', '~> 4.2'  # For keychain wrapper
    pod 'CryptoSwift', '~> 1.4'  # For cryptography
    pod 'BigInt', '~> 5.2'  # For large number operations
    pod 'Charts', '~> 3.6'  # For charting library
    
    // Add essential dogecoin libraries
    pod 'BitcoinKit.swift', '~> 2.0'  # Uncommented for cryptocurrency functionality
    pod 'secp256k1.swift', '~> 0.1'   # Add this for cryptographic operations
    pod 'HDWalletKit'  # Add this for HD wallet functionality
    
    // Add RxSwift to main target
    pod 'RxSwift', '~> 6.0'
    pod 'RxCocoa', '~> 6.0'
    
    target 'BreadWalletTests' do
        inherit! :search_paths
        // Pods for testing
        pod 'Quick', '~> 4.0'  # For BDD testing
        pod 'Nimble', '~> 9.2'  # For matcher framework
        pod 'RxBlocking', '~> 6.0'  # Add this for testing RX code
        pod 'RxTest', '~> 6.0'  # Add this for testing RX code
    end
end

// Add this post install hook
post_install do |installer|
    installer.pods_project.targets.each do |target|
        target.build_configurations.each do |config|
            config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
            config.build_settings['CLANG_ENABLE_MODULES'] = 'YES'
            config.build_settings['SWIFT_VERSION'] = '5.0'
            config.build_settings['ENABLE_BITCODE'] = 'NO'
            config.build_settings['OTHER_LDFLAGS'] = '$(inherited) -ObjC'
        end
    end
end
