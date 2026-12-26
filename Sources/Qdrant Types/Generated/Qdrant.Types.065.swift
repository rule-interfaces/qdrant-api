public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveShardOperation: Hashable, Sendable, JSON.Coded {
        public var moveShard: Qdrant.MoveShard

        public init(moveShard: Qdrant.MoveShard) {
            self.moveShard = moveShard
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicateShardOperation: Hashable, Sendable, JSON.Coded {
        public var replicateShard: Qdrant.ReplicateShard

        public init(replicateShard: Qdrant.ReplicateShard) {
            self.replicateShard = replicateShard
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortTransferOperation: Hashable, Sendable, JSON.Coded {
        public var abortTransfer: Qdrant.AbortShardTransfer

        public init(abortTransfer: Qdrant.AbortShardTransfer) {
            self.abortTransfer = abortTransfer
        }
    }
}
