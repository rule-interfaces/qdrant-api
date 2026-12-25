public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductQuantizationConfig: Hashable, Sendable, JSON.Coded {
        public var compression: Qdrant.ProductQuantizationConfig.Compression
        public var alwaysRam: Bool?
        public var memory: Qdrant.ProductQuantizationConfig.Memory?

        public init(compression: Qdrant.ProductQuantizationConfig.Compression, alwaysRam: Bool? = nil, memory: Qdrant.ProductQuantizationConfig.Memory? = nil) {
            self.compression = compression
            self.alwaysRam = alwaysRam
            self.memory = memory
        }
    }
}

extension Qdrant.ProductQuantizationConfig.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x4": .x4
            case "x8": .x8
            case "x16": .x16
            case "x32": .x32
            case "x64": .x64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x4: "x4"
        case .x8: "x8"
        case .x16: "x16"
        case .x32: "x32"
        case .x64: "x64"
        case .other(let value): value
        }
    }
}

extension Qdrant.ProductQuantizationConfig.Memory.Choice {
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

extension Qdrant.ProductQuantizationConfig.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) {
                    return .choice(try Qdrant.ProductQuantizationConfig.Memory.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.ProductQuantizationConfig.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ProductQuantizationConfig.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.ProductQuantizationConfig {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x4
        case x8
        case x16
        case x32
        case x64
        case other(String)
    }
}

extension Qdrant.ProductQuantizationConfig {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ProductQuantizationConfig.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
