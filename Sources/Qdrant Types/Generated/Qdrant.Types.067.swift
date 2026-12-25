public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicatePointsOperation: Hashable, Sendable, JSON.Coded {
        public var replicatePoints: Qdrant.ReplicatePoints

        public init(replicatePoints: Qdrant.ReplicatePoints) {
            self.replicatePoints = replicatePoints
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizationsSummary: Hashable, Sendable, JSON.Coded {
        public var queuedOptimizations: UInt
        public var queuedSegments: UInt
        public var queuedPoints: UInt
        public var idleSegments: UInt

        public init(queuedOptimizations: UInt, queuedSegments: UInt, queuedPoints: UInt, idleSegments: UInt) {
            self.queuedOptimizations = queuedOptimizations
            self.queuedSegments = queuedSegments
            self.queuedPoints = queuedPoints
            self.idleSegments = idleSegments
        }
    }
}
