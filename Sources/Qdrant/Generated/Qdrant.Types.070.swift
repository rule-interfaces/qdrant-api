public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizationsSummary: Hashable, Sendable, JSON.Coded {
        public var queuedOptimizations: Int64
        public var queuedSegments: Int64
        public var queuedPoints: Int64
        public var idleSegments: Int64

        public init(queuedOptimizations: Int64, queuedSegments: Int64, queuedPoints: Int64, idleSegments: Int64) {
            self.queuedOptimizations = queuedOptimizations
            self.queuedSegments = queuedSegments
            self.queuedPoints = queuedPoints
            self.idleSegments = idleSegments
        }
    }
}
