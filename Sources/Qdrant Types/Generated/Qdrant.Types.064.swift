public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropReplicaOperation: Hashable, Sendable, JSON.Coded {
        public var dropReplica: Qdrant.Replica

        public init(dropReplica: Qdrant.Replica) {
            self.dropReplica = dropReplica
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShardingKeyOperation: Hashable, Sendable, JSON.Coded {
        public var createShardingKey: Qdrant.CreateShardingKey

        public init(createShardingKey: Qdrant.CreateShardingKey) {
            self.createShardingKey = createShardingKey
        }
    }
}
