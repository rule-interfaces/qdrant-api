public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replica: Hashable, Sendable, JSON.Coded {
        public var shardId: UInt32
        public var peerId: UInt64

        public init(shardId: UInt32, peerId: UInt64) {
            self.shardId = shardId
            self.peerId = peerId
        }
    }
}
