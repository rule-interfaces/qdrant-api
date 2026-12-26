public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatetimeIndexParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.DatetimeIndexParams.TypeValue
        public var isPrincipal: Bool?
        public var onDisk: Bool?
        public var memory: Qdrant.DatetimeIndexParams.Memory?
        public var enableHnsw: Bool?
        public var nested: String?

        public init(isPrincipal: Bool? = nil, onDisk: Bool? = nil, memory: Qdrant.DatetimeIndexParams.Memory? = nil, enableHnsw: Bool? = nil, nested: String? = nil) {
            self.isPrincipal = isPrincipal
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
            self.type = .datetime
        }

        private init(type: Qdrant.DatetimeIndexParams.TypeValue, isPrincipal: Bool?, onDisk: Bool?, memory: Qdrant.DatetimeIndexParams.Memory?, enableHnsw: Bool?, nested: String?) {
            self.type = type
            self.isPrincipal = isPrincipal
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
        }
    }
}

extension Qdrant.DatetimeIndexParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.DatetimeIndexParams.Memory.Choice {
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

extension Qdrant.DatetimeIndexParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.DatetimeIndexParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.DatetimeIndexParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DatetimeIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.DatetimeIndexParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datetime
    }
}

extension Qdrant.DatetimeIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.DatetimeIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
