public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorConfig: Hashable, Sendable, JSON.Coded {
        public var modifier: Qdrant.SparseVectorConfig.Modifier?
        public var datatype: Qdrant.SparseVectorConfig.Datatype?

        public init(modifier: Qdrant.SparseVectorConfig.Modifier? = nil, datatype: Qdrant.SparseVectorConfig.Datatype? = nil) {
            self.modifier = modifier
            self.datatype = datatype
        }
    }
}

extension Qdrant.SparseVectorConfig.Modifier.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "idf": .idf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .idf: "idf"
        case .other(let value): value
        }
    }
}

extension Qdrant.SparseVectorConfig.Modifier {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("idf")].contains(json) { return .choice(try Qdrant.SparseVectorConfig.Modifier.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseVectorConfig.Modifier.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseVectorConfig.Modifier {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case idf
        case other(String)
    }
}

extension Qdrant.SparseVectorConfig.Datatype.Choice {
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

extension Qdrant.SparseVectorConfig.Datatype {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("float32"), .string("float16"), .string("uint8"), .string("turbo4"), .string("turbo8"), .string("turbo16")].contains(json) {
                    return .choice(try Qdrant.SparseVectorConfig.Datatype.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseVectorConfig.Datatype.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseVectorConfig.Datatype {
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

extension Qdrant.SparseVectorConfig {
    public enum Modifier: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseVectorConfig.Modifier.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.SparseVectorConfig {
    public enum Datatype: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseVectorConfig.Datatype.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
