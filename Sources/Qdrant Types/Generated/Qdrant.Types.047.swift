public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorParamsDiff: Hashable, Sendable, JSON.Coded {
        public var hnswConfig: Qdrant.VectorParamsDiff.HnswConfig?
        public var quantizationConfig: Qdrant.VectorParamsDiff.QuantizationConfig?
        public var onDisk: Bool?
        public var memory: Qdrant.VectorParamsDiff.Memory?

        public init(
            hnswConfig: Qdrant.VectorParamsDiff.HnswConfig? = nil,
            quantizationConfig: Qdrant.VectorParamsDiff.QuantizationConfig? = nil,
            onDisk: Bool? = nil,
            memory: Qdrant.VectorParamsDiff.Memory? = nil
        ) {
            self.hnswConfig = hnswConfig
            self.quantizationConfig = quantizationConfig
            self.onDisk = onDisk
            self.memory = memory
        }
    }
}

extension Qdrant.VectorParamsDiff.HnswConfig {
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

extension Qdrant.VectorParamsDiff.QuantizationConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .quantizationConfigDiff(try Qdrant.QuantizationConfigDiff.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .quantizationConfigDiff(let value): try Qdrant.QuantizationConfigDiff.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorParamsDiff.Memory.Choice {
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

extension Qdrant.VectorParamsDiff.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.VectorParamsDiff.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.VectorParamsDiff.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorParamsDiff.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.VectorParamsDiff {
    public enum HnswConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswConfigDiff(Qdrant.HnswConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorParamsDiff {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfigDiff(Qdrant.QuantizationConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.VectorParamsDiff {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.VectorParamsDiff.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
