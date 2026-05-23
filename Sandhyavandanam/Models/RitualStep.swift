import Foundation

struct RitualStep: Identifiable, Codable {
    var id: UUID = UUID()
    let title: String
    let sanskritMantra: String
    let transliteration: String
    let translation: String
    let instructions: [String]
    let imageName: String
    let audioName: String?
    
    // Coding keys to avoid decoding issues since id is auto-generated
    enum CodingKeys: String, CodingKey {
        case title
        case sanskritMantra
        case transliteration
        case translation
        case instructions
        case imageName
        case audioName
    }
    
    init(title: String, sanskritMantra: String, transliteration: String, translation: String, instructions: [String], imageName: String, audioName: String? = nil) {
        self.title = title
        self.sanskritMantra = sanskritMantra
        self.transliteration = transliteration
        self.translation = translation
        self.instructions = instructions
        self.imageName = imageName
        self.audioName = audioName
    }
}
