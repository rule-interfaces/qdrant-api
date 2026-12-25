public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropShardingKeyOperation: Hashable, Sendable, JSON.Coded {
        public var dropShardingKey: Qdrant.DropShardingKey

        public init(dropShardingKey: Qdrant.DropShardingKey) {
            self.dropShardingKey = dropShardingKey
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestartTransferOperation: Hashable, Sendable, JSON.Coded {
        public var restartTransfer: Qdrant.RestartTransfer

        public init(restartTransfer: Qdrant.RestartTransfer) {
            self.restartTransfer = restartTransfer
        }
    }
}
