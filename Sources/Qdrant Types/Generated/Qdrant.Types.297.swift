public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizerTelemetry: Hashable, Sendable, JSON.Coded {
        public var status: Qdrant.OptimizersStatus
        public var optimizations: Qdrant.OperationDurationStatistics
        public var log: [Qdrant.TrackerTelemetry]?

        public init(status: Qdrant.OptimizersStatus, optimizations: Qdrant.OperationDurationStatistics, log: [Qdrant.TrackerTelemetry]? = nil) {
            self.status = status
            self.optimizations = optimizations
            self.log = log
        }
    }
}
