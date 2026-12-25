public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortReshardingOperation: Hashable, Sendable, JSON.Coded {
        public var abortResharding: JSON

        public init(abortResharding: JSON) {
            self.abortResharding = abortResharding
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicatePointsOperation: Hashable, Sendable, JSON.Coded {
        public var replicatePoints: Qdrant.ReplicatePoints

        public init(replicatePoints: Qdrant.ReplicatePoints) {
            self.replicatePoints = replicatePoints
        }
    }
}
