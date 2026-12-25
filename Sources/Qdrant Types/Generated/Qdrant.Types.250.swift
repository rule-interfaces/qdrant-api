public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bm25Config: Hashable, Sendable, JSON.Coded {
        public var k: Double?
        public var b: Double?
        public var avgLen: Double?
        public var tokenizer: Qdrant.Bm25Config.Tokenizer?
        public var language: String?
        public var lowercase: Bool?
        public var asciiFolding: Bool?
        public var stopwords: Qdrant.Bm25Config.Stopwords?
        public var stemmer: Qdrant.Bm25Config.Stemmer?
        public var minTokenLen: UInt?
        public var maxTokenLen: UInt?

        public init(
            k: Double? = nil,
            b: Double? = nil,
            avgLen: Double? = nil,
            tokenizer: Qdrant.Bm25Config.Tokenizer? = nil,
            language: String? = nil,
            lowercase: Bool? = nil,
            asciiFolding: Bool? = nil,
            stopwords: Qdrant.Bm25Config.Stopwords? = nil,
            stemmer: Qdrant.Bm25Config.Stemmer? = nil,
            minTokenLen: UInt? = nil,
            maxTokenLen: UInt? = nil
        ) {
            self.k = k
            self.b = b
            self.avgLen = avgLen
            self.tokenizer = tokenizer
            self.language = language
            self.lowercase = lowercase
            self.asciiFolding = asciiFolding
            self.stopwords = stopwords
            self.stemmer = stemmer
            self.minTokenLen = minTokenLen
            self.maxTokenLen = maxTokenLen
        }
    }
}

extension Qdrant.Bm25Config.Tokenizer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefix": .prefix
            case "whitespace": .whitespace
            case "word": .word
            case "multilingual": .multilingual
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefix: "prefix"
        case .whitespace: "whitespace"
        case .word: "word"
        case .multilingual: "multilingual"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension Qdrant.Bm25Config.Stopwords {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .stopwordsInterface(try Qdrant.StopwordsInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stopwordsInterface(let value): try Qdrant.StopwordsInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Bm25Config.Stemmer {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .stemmingAlgorithm(try Qdrant.StemmingAlgorithm.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stemmingAlgorithm(let value): try Qdrant.StemmingAlgorithm.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Bm25Config {
    public enum Tokenizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefix
        case whitespace
        case word
        case multilingual
        case code
        case other(String)
    }
}

extension Qdrant.Bm25Config {
    public enum Stopwords: Hashable, Sendable, JSON.Coded {
        indirect case stopwordsInterface(Qdrant.StopwordsInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.Bm25Config {
    public enum Stemmer: Hashable, Sendable, JSON.Coded {
        indirect case stemmingAlgorithm(Qdrant.StemmingAlgorithm)
        indirect case any(JSON)
        case other(JSON)
    }
}
