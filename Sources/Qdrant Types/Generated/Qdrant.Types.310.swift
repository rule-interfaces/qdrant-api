public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseIndexConfig: Hashable, Sendable, JSON.Coded {
        public var indexType: Qdrant.SparseIndexType
        public var fullScanThreshold: UInt?
        public var datatype: Qdrant.SparseIndexConfig.Datatype?
        public var memory: Qdrant.SparseIndexConfig.Memory?

        public init(indexType: Qdrant.SparseIndexType, fullScanThreshold: UInt? = nil, datatype: Qdrant.SparseIndexConfig.Datatype? = nil, memory: Qdrant.SparseIndexConfig.Memory? = nil) {
            self.indexType = indexType
            self.fullScanThreshold = fullScanThreshold
            self.datatype = datatype
            self.memory = memory
        }
    }
}

extension Qdrant.SparseIndexConfig.Datatype.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "float32": .float32
            case "float16": .float16
            case "uint8": .uint8
            case "turbo4": .turbo4
            case "turbo8": .turbo8
            case "turbo16": .turbo16
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .float32: "float32"
        case .float16: "float16"
        case .uint8: "uint8"
        case .turbo4: "turbo4"
        case .turbo8: "turbo8"
        case .turbo16: "turbo16"
        case .other(let value): value
        }
    }
}

extension Qdrant.SparseIndexConfig.Datatype {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("float32"), .string("float16"), .string("uint8"), .string("turbo4"), .string("turbo8"), .string("turbo16")].contains(json) {
                    return .choice(try Qdrant.SparseIndexConfig.Datatype.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseIndexConfig.Datatype.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseIndexConfig.Datatype {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case float32
        case float16
        case uint8
        case turbo4
        case turbo8
        case turbo16
        case other(String)
    }
}

extension Qdrant.SparseIndexConfig.Memory.Choice {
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

extension Qdrant.SparseIndexConfig.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.SparseIndexConfig.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseIndexConfig.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseIndexConfig.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.SparseIndexConfig {
    public enum Datatype: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseIndexConfig.Datatype.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.SparseIndexConfig {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseIndexConfig.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
