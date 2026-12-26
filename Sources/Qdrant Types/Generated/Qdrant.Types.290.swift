public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShardTelemetry: Hashable, Sendable, JSON.Coded {
        public var totalOptimizedPoints: UInt
        public var variantName: String?
        public var status: Qdrant.LocalShardTelemetry.Status?
        public var vectorsSizeBytes: UInt?
        public var payloadsSizeBytes: UInt?
        public var numPoints: UInt?
        public var numVectors: UInt?
        public var numVectorsByName: [String: UInt]?
        public var segments: [Qdrant.SegmentTelemetry]?
        public var optimizations: Qdrant.LocalShardTelemetry.Optimizations?
        public var asyncScorer: Bool?
        public var indexedOnlyExcludedVectors: [String: UInt]?
        public var updateQueue: Qdrant.LocalShardTelemetry.UpdateQueue?
        public var history: Qdrant.LocalShardTelemetry.History?

        public init(
            totalOptimizedPoints: UInt,
            variantName: String? = nil,
            status: Qdrant.LocalShardTelemetry.Status? = nil,
            vectorsSizeBytes: UInt? = nil,
            payloadsSizeBytes: UInt? = nil,
            numPoints: UInt? = nil,
            numVectors: UInt? = nil,
            numVectorsByName: [String: UInt]? = nil,
            segments: [Qdrant.SegmentTelemetry]? = nil,
            optimizations: Qdrant.LocalShardTelemetry.Optimizations? = nil,
            asyncScorer: Bool? = nil,
            indexedOnlyExcludedVectors: [String: UInt]? = nil,
            updateQueue: Qdrant.LocalShardTelemetry.UpdateQueue? = nil,
            history: Qdrant.LocalShardTelemetry.History? = nil
        ) {
            self.totalOptimizedPoints = totalOptimizedPoints
            self.variantName = variantName
            self.status = status
            self.vectorsSizeBytes = vectorsSizeBytes
            self.payloadsSizeBytes = payloadsSizeBytes
            self.numPoints = numPoints
            self.numVectors = numVectors
            self.numVectorsByName = numVectorsByName
            self.segments = segments
            self.optimizations = optimizations
            self.asyncScorer = asyncScorer
            self.indexedOnlyExcludedVectors = indexedOnlyExcludedVectors
            self.updateQueue = updateQueue
            self.history = history
        }
    }
}

extension Qdrant.LocalShardTelemetry.Status.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "yellow": .yellow
            case "grey": .grey
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .yellow: "yellow"
        case .grey: "grey"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Qdrant.LocalShardTelemetry.Status {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("green"), .string("yellow"), .string("grey"), .string("red")].contains(json) {
                    return .choice(try Qdrant.LocalShardTelemetry.Status.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.LocalShardTelemetry.Status.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.LocalShardTelemetry.Status {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case yellow
        case grey
        case red
        case other(String)
    }
}

extension Qdrant.LocalShardTelemetry.Optimizations {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["optimizations", "status"]) { return .optimizerTelemetry(try Qdrant.OptimizerTelemetry.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .optimizerTelemetry(let value): try Qdrant.OptimizerTelemetry.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.LocalShardTelemetry.UpdateQueue {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["length"]) { return .shardUpdateQueueInfo(try Qdrant.ShardUpdateQueueInfo.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardUpdateQueueInfo(let value): try Qdrant.ShardUpdateQueueInfo.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.LocalShardTelemetry.History {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["generations", "version"]) { return .shardHistory(try Qdrant.ShardHistory.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardHistory(let value): try Qdrant.ShardHistory.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.LocalShardTelemetry {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.LocalShardTelemetry.Status.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.LocalShardTelemetry {
    public enum Optimizations: Hashable, Sendable, JSON.Coded {
        indirect case optimizerTelemetry(Qdrant.OptimizerTelemetry)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.LocalShardTelemetry {
    public enum UpdateQueue: Hashable, Sendable, JSON.Coded {
        indirect case shardUpdateQueueInfo(Qdrant.ShardUpdateQueueInfo)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.LocalShardTelemetry {
    public enum History: Hashable, Sendable, JSON.Coded {
        indirect case shardHistory(Qdrant.ShardHistory)
        indirect case any(JSON)
        case other(JSON)
    }
}
