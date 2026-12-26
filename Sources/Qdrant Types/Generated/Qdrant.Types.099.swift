public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionConfig: Hashable, Sendable, JSON.Coded {
        public var params: Qdrant.CollectionParams
        public var hnswConfig: Qdrant.HnswConfig
        public var optimizerConfig: Qdrant.OptimizersConfig
        public var walConfig: Qdrant.CollectionConfig.WalConfig?
        public var quantizationConfig: Qdrant.CollectionConfig.QuantizationConfig?
        public var strictModeConfig: Qdrant.CollectionConfig.StrictModeConfig?
        public var metadata: Qdrant.CollectionConfig.Metadata?
        public var rescoringStrategy: Qdrant.CollectionConfig.RescoringStrategy?

        public init(
            params: Qdrant.CollectionParams,
            hnswConfig: Qdrant.HnswConfig,
            optimizerConfig: Qdrant.OptimizersConfig,
            walConfig: Qdrant.CollectionConfig.WalConfig? = nil,
            quantizationConfig: Qdrant.CollectionConfig.QuantizationConfig? = nil,
            strictModeConfig: Qdrant.CollectionConfig.StrictModeConfig? = nil,
            metadata: Qdrant.CollectionConfig.Metadata? = nil,
            rescoringStrategy: Qdrant.CollectionConfig.RescoringStrategy? = nil
        ) {
            self.params = params
            self.hnswConfig = hnswConfig
            self.optimizerConfig = optimizerConfig
            self.walConfig = walConfig
            self.quantizationConfig = quantizationConfig
            self.strictModeConfig = strictModeConfig
            self.metadata = metadata
            self.rescoringStrategy = rescoringStrategy
        }
    }
}

extension Qdrant.CollectionConfig.WalConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["wal_capacity_mb", "wal_segments_ahead"]) { return .walConfig(try Qdrant.WalConfig.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .walConfig(let value): try Qdrant.WalConfig.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CollectionConfig.QuantizationConfig {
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

extension Qdrant.CollectionConfig.StrictModeConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .strictModeConfigOutput(try Qdrant.StrictModeConfigOutput.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .strictModeConfigOutput(let value): try Qdrant.StrictModeConfigOutput.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CollectionConfig.Metadata {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .payload(try JSON.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try JSON.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CollectionConfig.RescoringStrategy.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "by_segment": .bySegment
            case "by_shard": .byShard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .bySegment: "by_segment"
        case .byShard: "by_shard"
        case .other(let value): value
        }
    }
}

extension Qdrant.CollectionConfig.RescoringStrategy {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto"), .string("by_segment"), .string("by_shard")].contains(json) {
                    return .choice(try Qdrant.CollectionConfig.RescoringStrategy.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.CollectionConfig.RescoringStrategy.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CollectionConfig.RescoringStrategy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case bySegment
        case byShard
        case other(String)
    }
}

extension Qdrant.CollectionConfig {
    public enum WalConfig: Hashable, Sendable, JSON.Coded {
        indirect case walConfig(Qdrant.WalConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfig {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfig(Qdrant.QuantizationConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfig {
    public enum StrictModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeConfigOutput(Qdrant.StrictModeConfigOutput)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfig {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfig {
    public enum RescoringStrategy: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.CollectionConfig.RescoringStrategy.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
