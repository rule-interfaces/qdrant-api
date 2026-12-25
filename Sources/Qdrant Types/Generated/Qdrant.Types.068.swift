public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Optimization: Hashable, Sendable, JSON.Coded {
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var optimizer: String
        public var status: Qdrant.TrackerStatus
        public var segments: [Qdrant.OptimizationSegmentInfo]
        public var progress: Qdrant.ProgressTree

        public init(uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, optimizer: String, status: Qdrant.TrackerStatus, segments: [Qdrant.OptimizationSegmentInfo], progress: Qdrant.ProgressTree) {
            self.uuid = uuid
            self.optimizer = optimizer
            self.status = status
            self.segments = segments
            self.progress = progress
        }
    }
}
