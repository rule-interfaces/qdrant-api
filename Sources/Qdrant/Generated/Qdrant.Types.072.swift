public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingOptimization: Hashable, Sendable, JSON.Coded {
        public var optimizer: String
        public var segments: [Qdrant.OptimizationSegmentInfo]

        public init(optimizer: String, segments: [Qdrant.OptimizationSegmentInfo]) {
            self.optimizer = optimizer
            self.segments = segments
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizationSegmentInfo: Hashable, Sendable, JSON.Coded {
        public var uuid: String
        public var pointsCount: Int64

        public init(uuid: String, pointsCount: Int64) {
            self.uuid = uuid
            self.pointsCount = pointsCount
        }
    }
}
