public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Optimization: Hashable, Sendable, JSON.Coded {
        public var uuid: String
        public var optimizer: String
        public var status: Qdrant.TrackerStatus
        public var segments: [Qdrant.OptimizationSegmentInfo]
        public var progress: Qdrant.ProgressTree

        public init(uuid: String, optimizer: String, status: Qdrant.TrackerStatus, segments: [Qdrant.OptimizationSegmentInfo], progress: Qdrant.ProgressTree) {
            self.uuid = uuid
            self.optimizer = optimizer
            self.status = status
            self.segments = segments
            self.progress = progress
        }
    }
}
