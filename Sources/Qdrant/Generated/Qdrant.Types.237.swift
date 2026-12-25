public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopwordsSet: Hashable, Sendable, JSON.Coded {
        public var languages: [Qdrant.StopwordsSet.Languages]?
        public var custom: [String]?

        public init(languages: [Qdrant.StopwordsSet.Languages]? = nil, custom: [String]? = nil) {
            self.languages = languages
            self.custom = custom
        }
    }
}

extension Qdrant.StopwordsSet {
    public enum Languages: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case arabic
        case azerbaijani
        case basque
        case bengali
        case catalan
        case chinese
        case danish
        case dutch
        case english
        case finnish
        case french
        case german
        case greek
        case hebrew
        case hinglish
        case hungarian
        case indonesian
        case italian
        case japanese
        case kazakh
        case nepali
        case norwegian
        case portuguese
        case romanian
        case russian
        case slovene
        case spanish
        case swedish
        case tajik
        case turkish
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "arabic": .arabic
                case "azerbaijani": .azerbaijani
                case "basque": .basque
                case "bengali": .bengali
                case "catalan": .catalan
                case "chinese": .chinese
                case "danish": .danish
                case "dutch": .dutch
                case "english": .english
                case "finnish": .finnish
                case "french": .french
                case "german": .german
                case "greek": .greek
                case "hebrew": .hebrew
                case "hinglish": .hinglish
                case "hungarian": .hungarian
                case "indonesian": .indonesian
                case "italian": .italian
                case "japanese": .japanese
                case "kazakh": .kazakh
                case "nepali": .nepali
                case "norwegian": .norwegian
                case "portuguese": .portuguese
                case "romanian": .romanian
                case "russian": .russian
                case "slovene": .slovene
                case "spanish": .spanish
                case "swedish": .swedish
                case "tajik": .tajik
                case "turkish": .turkish
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .arabic: "arabic"
            case .azerbaijani: "azerbaijani"
            case .basque: "basque"
            case .bengali: "bengali"
            case .catalan: "catalan"
            case .chinese: "chinese"
            case .danish: "danish"
            case .dutch: "dutch"
            case .english: "english"
            case .finnish: "finnish"
            case .french: "french"
            case .german: "german"
            case .greek: "greek"
            case .hebrew: "hebrew"
            case .hinglish: "hinglish"
            case .hungarian: "hungarian"
            case .indonesian: "indonesian"
            case .italian: "italian"
            case .japanese: "japanese"
            case .kazakh: "kazakh"
            case .nepali: "nepali"
            case .norwegian: "norwegian"
            case .portuguese: "portuguese"
            case .romanian: "romanian"
            case .russian: "russian"
            case .slovene: "slovene"
            case .spanish: "spanish"
            case .swedish: "swedish"
            case .tajik: "tajik"
            case .turkish: "turkish"
            case .other(let value): value
            }
        }
    }
}
