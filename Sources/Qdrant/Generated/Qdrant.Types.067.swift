public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShardingKeyOperation: Hashable, Sendable, JSON.Coded {
        public var createShardingKey: Qdrant.CreateShardingKey

        public init(createShardingKey: Qdrant.CreateShardingKey) {
            self.createShardingKey = createShardingKey
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropShardingKeyOperation: Hashable, Sendable, JSON.Coded {
        public var dropShardingKey: Qdrant.DropShardingKey

        public init(dropShardingKey: Qdrant.DropShardingKey) {
            self.dropShardingKey = dropShardingKey
        }
    }
}
