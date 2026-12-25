public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replica: Hashable, Sendable, JSON.Coded {
        public var shardId: Int64
        public var peerId: Int64

        public init(shardId: Int64, peerId: Int64) {
            self.shardId = shardId
            self.peerId = peerId
        }
    }
}
