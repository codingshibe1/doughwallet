import Foundation
import Alamofire
import BitcoinKit

class NetworkService {
    // MARK: - Properties
    private let baseUrl = "https://api.blockcypher.com/v1/doge/main"
    private let apiKey = "YOUR_API_KEY" // Add your Blockcypher API key
    
    // MARK: - Public Methods
    func getBalance(for address: String, completion: @escaping (Result<Double, Error>) -> Void) {
        let url = "\(baseUrl)/addrs/\(address)/balance"
        
        AF.request(url).responseDecodable(of: BalanceResponse.self) { response in
            switch response.result {
            case .success(let balance):
                completion(.success(Double(balance.balance) / 100000000.0))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func broadcastTransaction(_ rawTransaction: String, completion: @escaping (Result<String, Error>) -> Void) {
        let url = "\(baseUrl)/txs/push"
        let parameters = ["tx": rawTransaction]
        
        AF.request(url,
                   method: .post,
                   parameters: parameters,
                   encoding: JSONEncoding.default)
            .responseDecodable(of: TransactionResponse.self) { response in
                switch response.result {
                case .success(let txResponse):
                    completion(.success(txResponse.tx.hash))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
    
    // MARK: - Response Models
    private struct BalanceResponse: Decodable {
        let balance: Int64
        let unconfirmedBalance: Int64
        
        enum CodingKeys: String, CodingKey {
            case balance = "final_balance"
            case unconfirmedBalance = "unconfirmed_balance"
        }
    }
    
    private struct TransactionResponse: Decodable {
        let tx: Transaction
        
        struct Transaction: Decodable {
            let hash: String
        }
    }
}

// End of file. No additional code.
