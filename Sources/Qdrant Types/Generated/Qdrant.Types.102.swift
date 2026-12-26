public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorParams: Hashable, Sendable, JSON.Coded {
        public var size: UInt64
        public var distance: Qdrant.VectorParams.Distance
        public var hnswConfig: Qdrant.VectorParams.HnswConfig?
        public var quantizationConfig: Qdrant.VectorParams.QuantizationConfig?
        public var onDisk: Bool?
        public var memory: Qdrant.VectorParams.Memory?
        public var datatype: Qdrant.VectorParams.Datatype?
        public var multivectorConfig: Qdrant.VectorParams.MultivectorConfig?

        public init(
            size: UInt64,
            distance: Qdrant.VectorParams.Distance,
            hnswConfig: Qdrant.VectorParams.HnswConfig? = nil,
            quantizationConfig: Qdrant.VectorParams.QuantizationConfig? = nil,
            onDisk: Bool? = nil,
            memory: Qdrant.VectorParams.Memory? = nil,
            datatype: Qdrant.VectorParams.Datatype? = nil,
            multivectorConfig: Qdrant.VectorParams.MultivectorConfig? = nil
        ) {
            self.size = size
            self.distance = distance
            self.hnswConfig = hnswConfig
            self.quantizationConfig = quantizationConfig
            self.onDisk = onDisk
            self.memory = memory
            self.datatype = datatype
            self.multivectorConfig = multivectorConfig
        }
    }
}

extension Qdrant.VectorParams.Distance {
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

extension Qdrant.VectorParams.HnswConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .hnswConfigDiff(try Qdrant.HnswConfigDiff.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hnswConfigDiff(let value): try Qdrant.HnswConfigDiff.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorParams.QuantizationConfig {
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

extension Qdrant.VectorParams.Memory.Choice {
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

extension Qdrant.VectorParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.VectorParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.VectorParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.VectorParams.Datatype.Choice {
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

extension Qdrant.VectorParams.Datatype {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("float32"), .string("uint8"), .string("float16"), .string("turbo4"), .string("turbo8"), .string("turbo16")].contains(json) {
                    return .choice(try Qdrant.VectorParams.Datatype.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.VectorParams.Datatype.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorParams.Datatype {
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

extension Qdrant.VectorParams.MultivectorConfig {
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

extension Qdrant.VectorParams {
    public enum Distance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclid
        case dot
        case manhattan
        case other(String)
    }
}

extension Qdrant.VectorParams {
    public enum HnswConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswConfigDiff(Qdrant.HnswConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorParams {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfig(Qdrant.QuantizationConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.VectorParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorParams {
    public enum Datatype: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.VectorParams.Datatype.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorParams {
    public enum MultivectorConfig: Hashable, Sendable, JSON.Coded {
        indirect case multiVectorConfig(Qdrant.MultiVectorConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}
