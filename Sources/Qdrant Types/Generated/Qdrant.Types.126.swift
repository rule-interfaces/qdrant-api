public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordIndexParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.KeywordIndexParams.TypeValue
        public var isTenant: Bool?
        public var onDisk: Bool?
        public var memory: Qdrant.KeywordIndexParams.Memory?
        public var enableHnsw: Bool?
        public var prefix: Bool?
        public var nested: String?

        public init(isTenant: Bool? = nil, onDisk: Bool? = nil, memory: Qdrant.KeywordIndexParams.Memory? = nil, enableHnsw: Bool? = nil, prefix: Bool? = nil, nested: String? = nil) {
            self.isTenant = isTenant
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.prefix = prefix
            self.nested = nested
            self.type = .keyword
        }

        private init(type: Qdrant.KeywordIndexParams.TypeValue, isTenant: Bool?, onDisk: Bool?, memory: Qdrant.KeywordIndexParams.Memory?, enableHnsw: Bool?, prefix: Bool?, nested: String?) {
            self.type = type
            self.isTenant = isTenant
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.prefix = prefix
            self.nested = nested
        }
    }
}

extension Qdrant.KeywordIndexParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.KeywordIndexParams.Memory.Choice {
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

extension Qdrant.KeywordIndexParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.KeywordIndexParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.KeywordIndexParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.KeywordIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.KeywordIndexParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keyword
    }
}

extension Qdrant.KeywordIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.KeywordIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
