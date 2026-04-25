import Foundation
import KeychainAccess

class SecureStorage {
    private let keychain = Keychain(service: "com.doughwallet.app")
    
    func saveMnemonic(_ mnemonic: String) throws {
        try keychain.set(mnemonic, key: "wallet_mnemonic")
    }
    
    func getMnemonic() throws -> String? {
        return try keychain.get("wallet_mnemonic")
    }
    
    func clearStorage() throws {
        try keychain.remove("wallet_mnemonic")
    }
}

// End of file. No additional code.
