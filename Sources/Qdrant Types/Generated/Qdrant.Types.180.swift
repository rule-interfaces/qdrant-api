public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarQuantizationConfig: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.ScalarQuantizationConfig.TypeValue
        public var quantile: Double?
        public var alwaysRam: Bool?
        public var memory: Qdrant.ScalarQuantizationConfig.Memory?

        public init(quantile: Double? = nil, alwaysRam: Bool? = nil, memory: Qdrant.ScalarQuantizationConfig.Memory? = nil) {
            self.quantile = quantile
            self.alwaysRam = alwaysRam
            self.memory = memory
            self.type = .int8
        }

        private init(type: Qdrant.ScalarQuantizationConfig.TypeValue, quantile: Double?, alwaysRam: Bool?, memory: Qdrant.ScalarQuantizationConfig.Memory?) {
            self.type = type
            self.quantile = quantile
            self.alwaysRam = alwaysRam
            self.memory = memory
        }
    }
}

extension Qdrant.ScalarQuantizationConfig.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.ScalarQuantizationConfig.Memory.Choice {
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

extension Qdrant.ScalarQuantizationConfig.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) {
                    return .choice(try Qdrant.ScalarQuantizationConfig.Memory.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.ScalarQuantizationConfig.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ScalarQuantizationConfig.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.ScalarQuantizationConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case int8
    }
}

extension Qdrant.ScalarQuantizationConfig {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ScalarQuantizationConfig.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
