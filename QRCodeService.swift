import Foundation
import UIKit
import CoreImage

class QRCodeService {
    // MARK: - Public Methods
    func generateQRCode(from string: String, size: CGFloat) -> UIImage? {
        guard let data = string.data(using: .utf8) else { return nil }
        
        if let filter = CIFilter(name: "CIQRCodeGenerator") {
            filter.setValue(data, forKey: "inputMessage")
            filter.setValue("H", forKey: "inputCorrectionLevel")
            
            if let qrImage = filter.outputImage {
                let transform = CGAffineTransform(scaleX: size / qrImage.extent.size.width,
                                                 y: size / qrImage.extent.size.height)
                let scaledQrImage = qrImage.transformed(by: transform)
                
                return UIImage(ciImage: scaledQrImage)
            }
        }
        return nil
    }
    
    func scanQRCode(fromImage image: UIImage, completion: @escaping (String?) -> Void) {
        guard let ciImage = CIImage(image: image) else {
            completion(nil)
            return
        }
        
        let detector = CIDetector(ofType: CIDetectorTypeQRCode,
                                 context: nil,
                                 options: [CIDetectorAccuracy: CIDetectorAccuracyHigh])
        
        let features = detector?.features(in: ciImage) as? [CIQRCodeFeature]
        completion(features?.first?.messageString)
    }
}

// End of file. No additional code.
