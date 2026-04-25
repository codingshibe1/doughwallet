import Foundation
import BitcoinKit

class TransactionHistoryService {
    // MARK: - Properties
    private let networkService: NetworkService
    private let walletManager: WalletManager
    
    // MARK: - Init
    init(networkService: NetworkService, walletManager: WalletManager) {
        self.networkService = networkService
        self.walletManager = walletManager
    }
    
    // MARK: - Public Methods
    func getTransactionHistory(for address: String, completion: @escaping (Result<[TransactionRecord], Error>) -> Void) {
        let url = "\(networkService.baseUrl)/addrs/\(address)/full"
        
        AF.request(url).responseDecodable(of: TransactionResponse.self) { response in
            switch response.result {
            case .success(let txResponse):
                let records = txResponse.txs.map { TransactionRecord(from: $0) }
                completion(.success(records))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // MARK: - Models
    struct TransactionRecord {
        let txHash: String
        let amount: Double
        let timestamp: Date
        let confirmations: Int
        let type: TransactionType
        
        enum TransactionType {
            case sent
            case received
        }
    }
    
    private struct TransactionResponse: Decodable {
        let txs: [Transaction]
        
        struct Transaction: Decodable {
            let hash: String
            let amount: Double
            let time: TimeInterval
            let confirmations: Int
        }
    }
}

// End of file. No additional code.
