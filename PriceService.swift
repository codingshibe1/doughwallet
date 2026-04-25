import Foundation
import Alamofire

class PriceService {
    // MARK: - Properties
    private let baseUrl = "https://api.coingecko.com/api/v3"
    
    // MARK: - Public Methods
    func getDogecoinPrice(completion: @escaping (Result<Double, Error>) -> Void) {
        let url = "\(baseUrl)/simple/price?ids=dogecoin&vs_currencies=usd"
        
        AF.request(url).responseDecodable(of: PriceResponse.self) { response in
            switch response.result {
            case .success(let priceData):
                completion(.success(priceData.dogecoin.usd))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // MARK: - Response Models
    private struct PriceResponse: Decodable {
        let dogecoin: DogecoinPrice
        
        struct DogecoinPrice: Decodable {
            let usd: Double
            
            enum CodingKeys: String, CodingKey {
                case usd = "usd"
            }
        }
        
        enum CodingKeys: String, CodingKey {
            case dogecoin = "dogecoin"
        }
    }
}

// End of file. No additional code.
