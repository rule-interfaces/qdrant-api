public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropShardingKey: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.ShardKey

        public init(shardKey: Qdrant.ShardKey) {
            self.shardKey = shardKey
        }
    }
}
