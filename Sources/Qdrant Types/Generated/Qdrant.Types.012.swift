public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizationsResponse: Hashable, Sendable, JSON.Coded {
        public var summary: Qdrant.OptimizationsSummary
        public var running: [Qdrant.Optimization]
        public var queued: [Qdrant.PendingOptimization]?
        public var completed: [Qdrant.Optimization]?
        public var idleSegments: [Qdrant.OptimizationSegmentInfo]?

        public init(
            summary: Qdrant.OptimizationsSummary,
            running: [Qdrant.Optimization],
            queued: [Qdrant.PendingOptimization]? = nil,
            completed: [Qdrant.Optimization]? = nil,
            idleSegments: [Qdrant.OptimizationSegmentInfo]? = nil
        ) {
            self.summary = summary
            self.running = running
            self.queued = queued
            self.completed = completed
            self.idleSegments = idleSegments
        }
    }
}
