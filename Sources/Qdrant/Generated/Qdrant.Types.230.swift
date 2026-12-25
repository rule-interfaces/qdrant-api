public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var initTimeMs: Int64?
        public var config: Qdrant.CollectionTelemetry.Config?
        public var shards: [Qdrant.ReplicaSetTelemetry]?
        public var transfers: [Qdrant.ShardTransferInfo]?
        public var resharding: [Qdrant.ReshardingTelemetry]?
        public var shardCleanTasks: [String: Qdrant.ShardCleanStatusTelemetry]?

        public init(
            id: String,
            initTimeMs: Int64? = nil,
            config: Qdrant.CollectionTelemetry.Config? = nil,
            shards: [Qdrant.ReplicaSetTelemetry]? = nil,
            transfers: [Qdrant.ShardTransferInfo]? = nil,
            resharding: [Qdrant.ReshardingTelemetry]? = nil,
            shardCleanTasks: [String: Qdrant.ShardCleanStatusTelemetry]? = nil
        ) {
            self.id = id
            self.initTimeMs = initTimeMs
            self.config = config
            self.shards = shards
            self.transfers = transfers
            self.resharding = resharding
            self.shardCleanTasks = shardCleanTasks
        }
    }
}

extension Qdrant.CollectionTelemetry {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case collectionConfigTelemetry(Qdrant.CollectionConfigTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["hnsw_config", "optimizer_config", "params", "rescoring_strategy", "wal_config"]) {
                        return .collectionConfigTelemetry(try Qdrant.CollectionConfigTelemetry.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .collectionConfigTelemetry(let value): try Qdrant.CollectionConfigTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
