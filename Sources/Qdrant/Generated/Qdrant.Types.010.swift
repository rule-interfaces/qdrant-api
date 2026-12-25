public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionClusterInfo: Hashable, Sendable, JSON.Coded {
        public var peerId: Int64
        public var shardCount: Int64
        public var localShards: [Qdrant.LocalShardInfo]
        public var remoteShards: [Qdrant.RemoteShardInfo]
        public var shardTransfers: [Qdrant.ShardTransferInfo]
        public var reshardingOperations: [Qdrant.ReshardingInfo]?

        public init(
            peerId: Int64,
            shardCount: Int64,
            localShards: [Qdrant.LocalShardInfo],
            remoteShards: [Qdrant.RemoteShardInfo],
            shardTransfers: [Qdrant.ShardTransferInfo],
            reshardingOperations: [Qdrant.ReshardingInfo]? = nil
        ) {
            self.peerId = peerId
            self.shardCount = shardCount
            self.localShards = localShards
            self.remoteShards = remoteShards
            self.shardTransfers = shardTransfers
            self.reshardingOperations = reshardingOperations
        }
    }
}
