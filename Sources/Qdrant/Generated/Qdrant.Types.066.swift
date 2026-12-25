public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortTransferOperation: Hashable, Sendable, JSON.Coded {
        public var abortTransfer: Qdrant.AbortShardTransfer

        public init(abortTransfer: Qdrant.AbortShardTransfer) {
            self.abortTransfer = abortTransfer
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropReplicaOperation: Hashable, Sendable, JSON.Coded {
        public var dropReplica: Qdrant.Replica

        public init(dropReplica: Qdrant.Replica) {
            self.dropReplica = dropReplica
        }
    }
}
