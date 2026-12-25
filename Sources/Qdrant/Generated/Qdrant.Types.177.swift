public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionParams: Hashable, Sendable, JSON.Coded {
        public var vectors: Qdrant.VectorsConfig?
        public var shardNumber: Int64?
        public var shardingMethod: Qdrant.CollectionParams.ShardingMethod?
        public var replicationFactor: Int64?
        public var writeConsistencyFactor: Int64?
        public var readFanOutFactor: Int64?
        public var readFanOutDelayMs: Int64?
        public var onDiskPayload: Bool?
        public var payload: Qdrant.CollectionParams.Payload?
        public var idTracker: Qdrant.CollectionParams.IdTracker?
        public var sparseVectors: [String: Qdrant.SparseVectorParams]?

        public init(
            vectors: Qdrant.VectorsConfig? = nil,
            shardNumber: Int64? = nil,
            shardingMethod: Qdrant.CollectionParams.ShardingMethod? = nil,
            replicationFactor: Int64? = nil,
            writeConsistencyFactor: Int64? = nil,
            readFanOutFactor: Int64? = nil,
            readFanOutDelayMs: Int64? = nil,
            onDiskPayload: Bool? = nil,
            payload: Qdrant.CollectionParams.Payload? = nil,
            idTracker: Qdrant.CollectionParams.IdTracker? = nil,
            sparseVectors: [String: Qdrant.SparseVectorParams]? = nil
        ) {
            self.vectors = vectors
            self.shardNumber = shardNumber
            self.shardingMethod = shardingMethod
            self.replicationFactor = replicationFactor
            self.writeConsistencyFactor = writeConsistencyFactor
            self.readFanOutFactor = readFanOutFactor
            self.readFanOutDelayMs = readFanOutDelayMs
            self.onDiskPayload = onDiskPayload
            self.payload = payload
            self.idTracker = idTracker
            self.sparseVectors = sparseVectors
        }
    }
}

extension Qdrant.CollectionParams.ShardingMethod {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case custom
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "custom": .custom
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .custom: "custom"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.CollectionParams {
    public enum ShardingMethod: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.CollectionParams.ShardingMethod.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto"), .string("custom")].contains(json) { return .choice(try Qdrant.CollectionParams.ShardingMethod.Choice.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.CollectionParams.ShardingMethod.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.CollectionParams {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case payloadStorageParams(Qdrant.PayloadStorageParams)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .payloadStorageParams(try Qdrant.PayloadStorageParams.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .payloadStorageParams(let value): try Qdrant.PayloadStorageParams.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.CollectionParams {
    public enum IdTracker: Hashable, Sendable, JSON.Coded {
        indirect case idTrackerParams(Qdrant.IdTrackerParams)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .idTrackerParams(try Qdrant.IdTrackerParams.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .idTrackerParams(let value): try Qdrant.IdTrackerParams.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
