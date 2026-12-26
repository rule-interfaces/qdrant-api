public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurboQuantQuantizationConfig: Hashable, Sendable, JSON.Coded {
        public var alwaysRam: Bool?
        public var memory: Qdrant.TurboQuantQuantizationConfig.Memory?
        public var bits: Qdrant.TurboQuantQuantizationConfig.Bits?

        public init(alwaysRam: Bool? = nil, memory: Qdrant.TurboQuantQuantizationConfig.Memory? = nil, bits: Qdrant.TurboQuantQuantizationConfig.Bits? = nil) {
            self.alwaysRam = alwaysRam
            self.memory = memory
            self.bits = bits
        }
    }
}

extension Qdrant.TurboQuantQuantizationConfig.Memory.Choice {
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

extension Qdrant.TurboQuantQuantizationConfig.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) {
                    return .choice(try Qdrant.TurboQuantQuantizationConfig.Memory.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.TurboQuantQuantizationConfig.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.TurboQuantQuantizationConfig.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.TurboQuantQuantizationConfig.Bits.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bits1": .bits1
            case "bits1_5": .bits15
            case "bits2": .bits2
            case "bits4": .bits4
            case "bits8": .bits8
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bits1: "bits1"
        case .bits15: "bits1_5"
        case .bits2: "bits2"
        case .bits4: "bits4"
        case .bits8: "bits8"
        case .other(let value): value
        }
    }
}

extension Qdrant.TurboQuantQuantizationConfig.Bits {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("bits1"), .string("bits1_5"), .string("bits2"), .string("bits4"), .string("bits8")].contains(json) {
                    return .choice(try Qdrant.TurboQuantQuantizationConfig.Bits.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.TurboQuantQuantizationConfig.Bits.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.TurboQuantQuantizationConfig.Bits {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bits1
        case bits15
        case bits2
        case bits4
        case bits8
        case other(String)
    }
}

extension Qdrant.TurboQuantQuantizationConfig {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.TurboQuantQuantizationConfig.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.TurboQuantQuantizationConfig {
    public enum Bits: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.TurboQuantQuantizationConfig.Bits.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
