public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionConfigTelemetry: Hashable, Sendable, JSON.Coded {
        public var params: Qdrant.CollectionParams
        public var hnswConfig: Qdrant.HnswConfig
        public var optimizerConfig: Qdrant.OptimizersConfig
        public var walConfig: Qdrant.WalConfig
        public var rescoringStrategy: Qdrant.CollectionConfigTelemetry.RescoringStrategy
        public var quantizationConfig: Qdrant.CollectionConfigTelemetry.QuantizationConfig?
        public var strictModeConfig: Qdrant.CollectionConfigTelemetry.StrictModeConfig?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: Qdrant.CollectionConfigTelemetry.Metadata?

        public init(
            params: Qdrant.CollectionParams,
            hnswConfig: Qdrant.HnswConfig,
            optimizerConfig: Qdrant.OptimizersConfig,
            walConfig: Qdrant.WalConfig,
            rescoringStrategy: Qdrant.CollectionConfigTelemetry.RescoringStrategy,
            quantizationConfig: Qdrant.CollectionConfigTelemetry.QuantizationConfig? = nil,
            strictModeConfig: Qdrant.CollectionConfigTelemetry.StrictModeConfig? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: Qdrant.CollectionConfigTelemetry.Metadata? = nil
        ) {
            self.params = params
            self.hnswConfig = hnswConfig
            self.optimizerConfig = optimizerConfig
            self.walConfig = walConfig
            self.rescoringStrategy = rescoringStrategy
            self.quantizationConfig = quantizationConfig
            self.strictModeConfig = strictModeConfig
            self.uuid = uuid
            self.metadata = metadata
        }
    }
}

extension Qdrant.CollectionConfigTelemetry.QuantizationConfig {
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

extension Qdrant.CollectionConfigTelemetry.StrictModeConfig {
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

extension Qdrant.CollectionConfigTelemetry.Metadata {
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

extension Qdrant.CollectionConfigTelemetry.RescoringStrategy {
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

extension Qdrant.CollectionConfigTelemetry {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfig(Qdrant.QuantizationConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfigTelemetry {
    public enum StrictModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeConfigOutput(Qdrant.StrictModeConfigOutput)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfigTelemetry {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionConfigTelemetry {
    public enum RescoringStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case bySegment
        case byShard
        case other(String)
    }
}
