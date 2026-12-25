public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorDataConfig: Hashable, Sendable, JSON.Coded {
        public var size: UInt
        public var distance: Qdrant.VectorDataConfig.Distance
        public var storageType: Qdrant.VectorStorageType
        public var index: Qdrant.Indexes
        public var quantizationConfig: Qdrant.VectorDataConfig.QuantizationConfig?
        public var multivectorConfig: Qdrant.VectorDataConfig.MultivectorConfig?
        public var datatype: Qdrant.VectorDataConfig.Datatype?

        public init(
            size: UInt,
            distance: Qdrant.VectorDataConfig.Distance,
            storageType: Qdrant.VectorStorageType,
            index: Qdrant.Indexes,
            quantizationConfig: Qdrant.VectorDataConfig.QuantizationConfig? = nil,
            multivectorConfig: Qdrant.VectorDataConfig.MultivectorConfig? = nil,
            datatype: Qdrant.VectorDataConfig.Datatype? = nil
        ) {
            self.size = size
            self.distance = distance
            self.storageType = storageType
            self.index = index
            self.quantizationConfig = quantizationConfig
            self.multivectorConfig = multivectorConfig
            self.datatype = datatype
        }
    }
}

extension Qdrant.VectorDataConfig.Distance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cosine": .cosine
            case "Euclid": .euclid
            case "Dot": .dot
            case "Manhattan": .manhattan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "Cosine"
        case .euclid: "Euclid"
        case .dot: "Dot"
        case .manhattan: "Manhattan"
        case .other(let value): value
        }
    }
}

extension Qdrant.VectorDataConfig.QuantizationConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .quantizationConfig(try Qdrant.QuantizationConfig.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .quantizationConfig(let value): try Qdrant.QuantizationConfig.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorDataConfig.MultivectorConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["comparator"] == .string("max_sim") { return .multiVectorConfig(try Qdrant.MultiVectorConfig.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .multiVectorConfig(let value): try Qdrant.MultiVectorConfig.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorDataConfig.Datatype.Choice {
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

extension Qdrant.VectorDataConfig.Datatype {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("float32"), .string("float16"), .string("uint8"), .string("turbo4"), .string("turbo8"), .string("turbo16")].contains(json) {
                    return .choice(try Qdrant.VectorDataConfig.Datatype.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.VectorDataConfig.Datatype.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorDataConfig.Datatype {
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

extension Qdrant.VectorDataConfig {
    public enum Distance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclid
        case dot
        case manhattan
        case other(String)
    }
}

extension Qdrant.VectorDataConfig {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfig(Qdrant.QuantizationConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorDataConfig {
    public enum MultivectorConfig: Hashable, Sendable, JSON.Coded {
        indirect case multiVectorConfig(Qdrant.MultiVectorConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorDataConfig {
    public enum Datatype: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.VectorDataConfig.Datatype.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
