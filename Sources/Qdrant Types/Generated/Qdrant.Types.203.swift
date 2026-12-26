public import JSON

extension Qdrant {
    public enum StopwordsInterface: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.StopwordsInterface.Choice)
        indirect case stopwordsSet(Qdrant.StopwordsSet)
        case other(JSON)
    }
}

extension Qdrant.StopwordsInterface.Choice {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Qdrant.StopwordsInterface {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("arabic"),
                        .string("azerbaijani"),
                        .string("basque"),
                        .string("bengali"),
                        .string("catalan"),
                        .string("chinese"),
                        .string("danish"),
                        .string("dutch"),
                        .string("english"),
                        .string("finnish"),
                        .string("french"),
                        .string("german"),
                        .string("greek"),
                        .string("hebrew"),
                        .string("hinglish"),
                        .string("hungarian"),
                        .string("indonesian"),
                        .string("italian"),
                        .string("japanese"),
                        .string("kazakh"),
                        .string("nepali"),
                        .string("norwegian"),
                        .string("portuguese"),
                        .string("romanian"),
                        .string("russian"),
                        .string("slovene"),
                        .string("spanish"),
                        .string("swedish"),
                        .string("tajik"),
                        .string("turkish"),
                    ].contains(json)
                {
                    return .choice(try Qdrant.StopwordsInterface.Choice.coder.parse(json: json))
                }
                if json.isObject { return .stopwordsSet(try Qdrant.StopwordsSet.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.StopwordsInterface.Choice.coder.json(value)
                case .stopwordsSet(let value): try Qdrant.StopwordsSet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.StopwordsInterface {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    }
}
