public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextIndexParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.TextIndexParams.TypeValue
        public var tokenizer: Qdrant.TextIndexParams.Tokenizer?
        public var minTokenLen: UInt?
        public var maxTokenLen: UInt?
        public var lowercase: Bool?
        public var asciiFolding: Bool?
        public var phraseMatching: Bool?
        public var stopwords: Qdrant.TextIndexParams.Stopwords?
        public var onDisk: Bool?
        public var memory: Qdrant.TextIndexParams.Memory?
        public var stemmer: Qdrant.TextIndexParams.Stemmer?
        public var enableHnsw: Bool?
        public var scoring: Qdrant.TextIndexParams.Scoring?
        public var nested: String?

        public init(
            tokenizer: Qdrant.TextIndexParams.Tokenizer? = nil,
            minTokenLen: UInt? = nil,
            maxTokenLen: UInt? = nil,
            lowercase: Bool? = nil,
            asciiFolding: Bool? = nil,
            phraseMatching: Bool? = nil,
            stopwords: Qdrant.TextIndexParams.Stopwords? = nil,
            onDisk: Bool? = nil,
            memory: Qdrant.TextIndexParams.Memory? = nil,
            stemmer: Qdrant.TextIndexParams.Stemmer? = nil,
            enableHnsw: Bool? = nil,
            scoring: Qdrant.TextIndexParams.Scoring? = nil,
            nested: String? = nil
        ) {
            self.tokenizer = tokenizer
            self.minTokenLen = minTokenLen
            self.maxTokenLen = maxTokenLen
            self.lowercase = lowercase
            self.asciiFolding = asciiFolding
            self.phraseMatching = phraseMatching
            self.stopwords = stopwords
            self.onDisk = onDisk
            self.memory = memory
            self.stemmer = stemmer
            self.enableHnsw = enableHnsw
            self.scoring = scoring
            self.nested = nested
            self.type = .text
        }

        private init(
            type: Qdrant.TextIndexParams.TypeValue,
            tokenizer: Qdrant.TextIndexParams.Tokenizer?,
            minTokenLen: UInt?,
            maxTokenLen: UInt?,
            lowercase: Bool?,
            asciiFolding: Bool?,
            phraseMatching: Bool?,
            stopwords: Qdrant.TextIndexParams.Stopwords?,
            onDisk: Bool?,
            memory: Qdrant.TextIndexParams.Memory?,
            stemmer: Qdrant.TextIndexParams.Stemmer?,
            enableHnsw: Bool?,
            scoring: Qdrant.TextIndexParams.Scoring?,
            nested: String?
        ) {
            self.type = type
            self.tokenizer = tokenizer
            self.minTokenLen = minTokenLen
            self.maxTokenLen = maxTokenLen
            self.lowercase = lowercase
            self.asciiFolding = asciiFolding
            self.phraseMatching = phraseMatching
            self.stopwords = stopwords
            self.onDisk = onDisk
            self.memory = memory
            self.stemmer = stemmer
            self.enableHnsw = enableHnsw
            self.scoring = scoring
            self.nested = nested
        }
    }
}

extension Qdrant.TextIndexParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.TextIndexParams.Tokenizer {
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

extension Qdrant.TextIndexParams.Stopwords {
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

extension Qdrant.TextIndexParams.Memory.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cold": .cold
            case "cached": .cached
            case "pinned": .pinned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cold: "cold"
        case .cached: "cached"
        case .pinned: "pinned"
        case .other(let value): value
        }
    }
}

extension Qdrant.TextIndexParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.TextIndexParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.TextIndexParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.TextIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.TextIndexParams.Stemmer {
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

extension Qdrant.TextIndexParams.Scoring {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .textScoringInterface(try Qdrant.TextScoringInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textScoringInterface(let value): try Qdrant.TextScoringInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.TextIndexParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Qdrant.TextIndexParams {
    public enum Tokenizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefix
        case whitespace
        case word
        case multilingual
        case code
        case other(String)
    }
}

extension Qdrant.TextIndexParams {
    public enum Stopwords: Hashable, Sendable, JSON.Coded {
        indirect case stopwordsInterface(Qdrant.StopwordsInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.TextIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.TextIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.TextIndexParams {
    public enum Stemmer: Hashable, Sendable, JSON.Coded {
        indirect case stemmingAlgorithm(Qdrant.StemmingAlgorithm)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.TextIndexParams {
    public enum Scoring: Hashable, Sendable, JSON.Coded {
        indirect case textScoringInterface(Qdrant.TextScoringInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}
