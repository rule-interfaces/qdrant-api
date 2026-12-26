public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedCollectionTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var shards: [Qdrant.DistributedShardTelemetry]?
        public var reshardings: [Qdrant.ReshardingInfo]?
        public var shardTransfers: [Qdrant.ShardTransferInfo]?

        public init(id: String, shards: [Qdrant.DistributedShardTelemetry]? = nil, reshardings: [Qdrant.ReshardingInfo]? = nil, shardTransfers: [Qdrant.ShardTransferInfo]? = nil) {
            self.id = id
            self.shards = shards
            self.reshardings = reshardings
            self.shardTransfers = shardTransfers
        }
    }
}
