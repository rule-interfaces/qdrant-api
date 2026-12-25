public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowballParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var language: Qdrant.SnowballParams.Language

        public init(type: String, language: Qdrant.SnowballParams.Language) {
            self.type = type
            self.language = language
        }
    }
}

extension Qdrant.SnowballParams {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case arabic
        case armenian
        case danish
        case dutch
        case english
        case finnish
        case french
        case german
        case greek
        case hungarian
        case italian
        case norwegian
        case portuguese
        case romanian
        case russian
        case spanish
        case swedish
        case tamil
        case turkish
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "arabic": .arabic
                case "armenian": .armenian
                case "danish": .danish
                case "dutch": .dutch
                case "english": .english
                case "finnish": .finnish
                case "french": .french
                case "german": .german
                case "greek": .greek
                case "hungarian": .hungarian
                case "italian": .italian
                case "norwegian": .norwegian
                case "portuguese": .portuguese
                case "romanian": .romanian
                case "russian": .russian
                case "spanish": .spanish
                case "swedish": .swedish
                case "tamil": .tamil
                case "turkish": .turkish
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .arabic: "arabic"
            case .armenian: "armenian"
            case .danish: "danish"
            case .dutch: "dutch"
            case .english: "english"
            case .finnish: "finnish"
            case .french: "french"
            case .german: "german"
            case .greek: "greek"
            case .hungarian: "hungarian"
            case .italian: "italian"
            case .norwegian: "norwegian"
            case .portuguese: "portuguese"
            case .romanian: "romanian"
            case .russian: "russian"
            case .spanish: "spanish"
            case .swedish: "swedish"
            case .tamil: "tamil"
            case .turkish: "turkish"
            case .other(let value): value
            }
        }
    }
}
