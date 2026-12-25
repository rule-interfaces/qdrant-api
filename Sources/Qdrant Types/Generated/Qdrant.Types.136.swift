public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortShardTransfer: Hashable, Sendable, JSON.Coded {
        public var shardId: UInt32
        public var toPeerId: UInt64
        public var fromPeerId: UInt64

        public init(shardId: UInt32, toPeerId: UInt64, fromPeerId: UInt64) {
            self.shardId = shardId
            self.toPeerId = toPeerId
            self.fromPeerId = fromPeerId
        }
    }
}
