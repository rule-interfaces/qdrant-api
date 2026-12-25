public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FloatIndexParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.FloatIndexParams.TypeValue
        public var isPrincipal: Bool?
        public var onDisk: Bool?
        public var memory: Qdrant.FloatIndexParams.Memory?
        public var enableHnsw: Bool?
        public var nested: String?

        public init(isPrincipal: Bool? = nil, onDisk: Bool? = nil, memory: Qdrant.FloatIndexParams.Memory? = nil, enableHnsw: Bool? = nil, nested: String? = nil) {
            self.isPrincipal = isPrincipal
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
            self.type = .float
        }

        private init(type: Qdrant.FloatIndexParams.TypeValue, isPrincipal: Bool?, onDisk: Bool?, memory: Qdrant.FloatIndexParams.Memory?, enableHnsw: Bool?, nested: String?) {
            self.type = type
            self.isPrincipal = isPrincipal
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
        }
    }
}

extension Qdrant.FloatIndexParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.FloatIndexParams.Memory.Choice {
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

extension Qdrant.FloatIndexParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.FloatIndexParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.FloatIndexParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.FloatIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.FloatIndexParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case float
    }
}

extension Qdrant.FloatIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.FloatIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
