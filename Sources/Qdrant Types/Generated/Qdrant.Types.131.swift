public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoolIndexParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.BoolIndexParams.TypeValue
        public var onDisk: Bool?
        public var memory: Qdrant.BoolIndexParams.Memory?
        public var enableHnsw: Bool?
        public var nested: String?

        public init(onDisk: Bool? = nil, memory: Qdrant.BoolIndexParams.Memory? = nil, enableHnsw: Bool? = nil, nested: String? = nil) {
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
            self.type = .bool
        }

        private init(type: Qdrant.BoolIndexParams.TypeValue, onDisk: Bool?, memory: Qdrant.BoolIndexParams.Memory?, enableHnsw: Bool?, nested: String?) {
            self.type = type
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
        }
    }
}

extension Qdrant.BoolIndexParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.BoolIndexParams.Memory.Choice {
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

extension Qdrant.BoolIndexParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.BoolIndexParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.BoolIndexParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.BoolIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.BoolIndexParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bool
    }
}

extension Qdrant.BoolIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.BoolIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
