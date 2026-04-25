import Foundation
import BitcoinKit

class UTXOService {
    // MARK: - Properties
    private let networkService: NetworkService
    
    // MARK: - Init
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    // MARK: - Public Methods
    func getUTXOs(for address: String, completion: @escaping (Result<[UTXO], Error>) -> Void) {
        let url = "\(networkService.baseUrl)/addrs/\(address)/utxo"
        
        AF.request(url).responseDecodable(of: [UTXOResponse].self) { response in
            switch response.result {
            case .success(let utxos):
                let mappedUTXOs = utxos.map { UTXO(response: $0) }
                completion(.success(mappedUTXOs))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // MARK: - Models
    struct UTXO {
        let txId: String
        let vout: Int
        let amount: Double
        let confirmations: Int
        let script: String
        
        init(response: UTXOResponse) {
            self.txId = response.txid
            self.vout = response.vout
            self.amount = Double(response.value) / 100000000.0
            self.confirmations = response.confirmations
            self.script = response.script
        }
    }
    
    private struct UTXOResponse: Decodable {
        let txid: String
        let vout: Int
        let value: Int64
        let confirmations: Int
        let script: String
    }
}

// End of file. No additional code.
