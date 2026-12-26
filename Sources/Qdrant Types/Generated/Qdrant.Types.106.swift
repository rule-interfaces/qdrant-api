public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseIndexParams: Hashable, Sendable, JSON.Coded {
        public var fullScanThreshold: UInt?
        public var onDisk: Bool?
        public var memory: Qdrant.SparseIndexParams.Memory?
        public var datatype: Qdrant.SparseIndexParams.Datatype?

        public init(fullScanThreshold: UInt? = nil, onDisk: Bool? = nil, memory: Qdrant.SparseIndexParams.Memory? = nil, datatype: Qdrant.SparseIndexParams.Datatype? = nil) {
            self.fullScanThreshold = fullScanThreshold
            self.onDisk = onDisk
            self.memory = memory
            self.datatype = datatype
        }
    }
}

extension Qdrant.SparseIndexParams.Memory.Choice {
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

extension Qdrant.SparseIndexParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.SparseIndexParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseIndexParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseIndexParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.SparseIndexParams.Datatype.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "float32": .float32
            case "uint8": .uint8
            case "float16": .float16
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
        case .uint8: "uint8"
        case .float16: "float16"
        case .turbo4: "turbo4"
        case .turbo8: "turbo8"
        case .turbo16: "turbo16"
        case .other(let value): value
        }
    }
}

extension Qdrant.SparseIndexParams.Datatype {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("float32"), .string("uint8"), .string("float16"), .string("turbo4"), .string("turbo8"), .string("turbo16")].contains(json) {
                    return .choice(try Qdrant.SparseIndexParams.Datatype.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseIndexParams.Datatype.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseIndexParams.Datatype {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case float32
        case uint8
        case float16
        case turbo4
        case turbo8
        case turbo16
        case other(String)
    }
}

extension Qdrant.SparseIndexParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseIndexParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.SparseIndexParams {
    public enum Datatype: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseIndexParams.Datatype.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
