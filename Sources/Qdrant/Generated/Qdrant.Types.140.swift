public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortShardTransfer: Hashable, Sendable, JSON.Coded {
        public var shardId: Int64
        public var toPeerId: Int64
        public var fromPeerId: Int64

        public init(shardId: Int64, toPeerId: Int64, fromPeerId: Int64) {
            self.shardId = shardId
            self.toPeerId = toPeerId
            self.fromPeerId = fromPeerId
        }
    }
}
