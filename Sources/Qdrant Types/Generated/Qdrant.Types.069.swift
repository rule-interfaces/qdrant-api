public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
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
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var pointsCount: UInt

        public init(uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, pointsCount: UInt) {
            self.uuid = uuid
            self.pointsCount = pointsCount
        }
    }
}
