import Foundation
import BitcoinKit

class FeeService {
    // MARK: - Properties
    private let networkService: NetworkService
    
    // MARK: - Init
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    // MARK: - Public Methods
    func getFeeRate(completion: @escaping (Result<FeeRate, Error>) -> Void) {
        let url = "\(networkService.baseUrl)/fees/recommended"
        
        AF.request(url).responseDecodable(of: FeeRateResponse.self) { response in
            switch response.result {
            case .success(let feeResponse):
                let feeRate = FeeRate(low: feeResponse.lowFee,
                                     medium: feeResponse.mediumFee,
                                     high: feeResponse.highFee)
                completion(.success(feeRate))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // MARK: - Models
    struct FeeRate {
        let low: Int        // satoshis per byte
        let medium: Int
        let high: Int
    }
    
    private struct FeeRateResponse: Decodable {
        let lowFee: Int
        let mediumFee: Int
        let highFee: Int
        
        enum CodingKeys: String, CodingKey {
            case lowFee = "low_fee_per_kb"
            case mediumFee = "medium_fee_per_kb"
            case highFee = "high_fee_per_kb"
        }
    }
}

// End of file. No additional code.
