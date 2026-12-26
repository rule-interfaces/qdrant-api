public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinaryQuantizationConfig: Hashable, Sendable, JSON.Coded {
        public var alwaysRam: Bool?
        public var memory: Qdrant.BinaryQuantizationConfig.Memory?
        public var encoding: Qdrant.BinaryQuantizationConfig.Encoding?
        public var queryEncoding: Qdrant.BinaryQuantizationConfig.QueryEncoding?

        public init(
            alwaysRam: Bool? = nil,
            memory: Qdrant.BinaryQuantizationConfig.Memory? = nil,
            encoding: Qdrant.BinaryQuantizationConfig.Encoding? = nil,
            queryEncoding: Qdrant.BinaryQuantizationConfig.QueryEncoding? = nil
        ) {
            self.alwaysRam = alwaysRam
            self.memory = memory
            self.encoding = encoding
            self.queryEncoding = queryEncoding
        }
    }
}

extension Qdrant.BinaryQuantizationConfig.Memory.Choice {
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

extension Qdrant.BinaryQuantizationConfig.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) {
                    return .choice(try Qdrant.BinaryQuantizationConfig.Memory.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.BinaryQuantizationConfig.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.BinaryQuantizationConfig.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.BinaryQuantizationConfig.Encoding.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one_bit": .oneBit
            case "two_bits": .twoBits
            case "one_and_half_bits": .oneAndHalfBits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneBit: "one_bit"
        case .twoBits: "two_bits"
        case .oneAndHalfBits: "one_and_half_bits"
        case .other(let value): value
        }
    }
}

extension Qdrant.BinaryQuantizationConfig.Encoding {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("one_bit"), .string("two_bits"), .string("one_and_half_bits")].contains(json) {
                    return .choice(try Qdrant.BinaryQuantizationConfig.Encoding.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.BinaryQuantizationConfig.Encoding.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.BinaryQuantizationConfig.Encoding {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneBit
        case twoBits
        case oneAndHalfBits
        case other(String)
    }
}

extension Qdrant.BinaryQuantizationConfig.QueryEncoding.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "binary": .binary
            case "scalar4bits": .scalar4bits
            case "scalar8bits": .scalar8bits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .binary: "binary"
        case .scalar4bits: "scalar4bits"
        case .scalar8bits: "scalar8bits"
        case .other(let value): value
        }
    }
}

extension Qdrant.BinaryQuantizationConfig.QueryEncoding {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("default"), .string("binary"), .string("scalar4bits"), .string("scalar8bits")].contains(json) {
                    return .choice(try Qdrant.BinaryQuantizationConfig.QueryEncoding.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.BinaryQuantizationConfig.QueryEncoding.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.BinaryQuantizationConfig.QueryEncoding {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case binary
        case scalar4bits
        case scalar8bits
        case other(String)
    }
}

extension Qdrant.BinaryQuantizationConfig {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.BinaryQuantizationConfig.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.BinaryQuantizationConfig {
    public enum Encoding: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.BinaryQuantizationConfig.Encoding.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.BinaryQuantizationConfig {
    public enum QueryEncoding: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.BinaryQuantizationConfig.QueryEncoding.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
