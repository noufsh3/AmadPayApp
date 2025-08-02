import Foundation
import Alamofire
import Combine
import SwiftUI
import PhotosUI


class AtharService{
    
    
    let url = "https://scorpion-civil-admittedly.ngrok-free.app/ather"
    let imagesURL = "https://scorpion-civil-admittedly.ngrok-free.app/ocr/parse-receipt-llama-vision"



    
    func sendMessageToAthar(message: String, completion: @escaping (String?) -> Void) {
        let parameters = message // raw body string
        let queryParams: Parameters = ["query": message]
        
        // Build URL with query parameters
        var components = URLComponents(string: url)!
        components.queryItems = queryParams.map { URLQueryItem(name: $0.key, value: "\($0.value)") }
        
        guard let fullURL = components.url else {
            print("Invalid URL")
            completion(nil)
            return
        }
        
        // Send request
        AF.request(
            fullURL,
            method: .post,
            parameters: queryParams,
            encoding: RawStringEncoding(body: parameters),
            headers: ["Content-Type": "application/x-www-form-urlencoded"]
        ).responseString { response in
            switch response.result {
            case .success(let value):
                print("✅ Response: \(value)")
                completion(value)
            case .failure(let error):
                print("❌ Error: \(error)")
                completion("Athar is offline, it will come back soon...")
            }
        }
    }

    
    
    func sendImageToOCR(data: Data) {

        AF.upload(multipartFormData: { multipart in
        multipart.append(data, withName: "file", fileName: "receipt.jpg", mimeType: "image/jpeg")
        }, to: imagesURL)
        .response { response in
        if let data = response.data, let result = String(data: data, encoding: .utf8) {
        print("✅ Server response: \(result)")
        } else if let error = response.error {
        print("❌ Upload failed: \(error)")
        }
        }
        
    }
    
    
    struct OpenAiCompletionBody: Encodable {
        let model: String
        let prompt: String
        let temperature: Float?
    }
    
    struct OpenAiCompletionsResponse: Decodable {
        let id: String
        let choices: [OpenAiCompletionChoice]
    }
    
    
    struct OpenAiCompletionChoice: Decodable {
        let text: String
    }
    
    
    
    struct RawStringEncoding: ParameterEncoding {
        private let body: String
        
        init(body: String) {
            self.body = body
        }
        
        func encode(_ urlRequest: URLRequestConvertible, with parameters: Parameters?) throws -> URLRequest {
            var request = try urlRequest.asURLRequest()
            request.httpBody = body.data(using: .utf8)
            return request
        }
    }
}
