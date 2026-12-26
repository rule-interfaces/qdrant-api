public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartReshardingOperation: Hashable, Sendable, JSON.Coded {
        public var startResharding: Qdrant.StartResharding

        public init(startResharding: Qdrant.StartResharding) {
            self.startResharding = startResharding
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortReshardingOperation: Hashable, Sendable, JSON.Coded {
        public var abortResharding: JSON

        public init(abortResharding: JSON) {
            self.abortResharding = abortResharding
        }
    }
}
