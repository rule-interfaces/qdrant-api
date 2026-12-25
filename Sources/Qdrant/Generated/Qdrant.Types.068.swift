public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestartTransferOperation: Hashable, Sendable, JSON.Coded {
        public var restartTransfer: Qdrant.RestartTransfer

        public init(restartTransfer: Qdrant.RestartTransfer) {
            self.restartTransfer = restartTransfer
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartReshardingOperation: Hashable, Sendable, JSON.Coded {
        public var startResharding: Qdrant.StartResharding

        public init(startResharding: Qdrant.StartResharding) {
            self.startResharding = startResharding
        }
    }
}
