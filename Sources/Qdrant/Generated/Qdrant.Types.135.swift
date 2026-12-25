public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UuidIndexParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var isTenant: Bool?
        public var onDisk: Bool?
        public var memory: Qdrant.UuidIndexParams.Memory?
        public var enableHnsw: Bool?
        public var nested: String?

        public init(type: String, isTenant: Bool? = nil, onDisk: Bool? = nil, memory: Qdrant.UuidIndexParams.Memory? = nil, enableHnsw: Bool? = nil, nested: String? = nil) {
            self.type = type
            self.isTenant = isTenant
            self.onDisk = onDisk
            self.memory = memory
            self.enableHnsw = enableHnsw
            self.nested = nested
        }
    }
}

extension Qdrant.UuidIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case cold
        case cached
        case pinned
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "cold": .cold
                case "cached": .cached
                case "pinned": .pinned
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .cold: "cold"
            case .cached: "cached"
            case .pinned: "pinned"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.UuidIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.UuidIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.UuidIndexParams.Memory.Choice.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.UuidIndexParams.Memory.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
