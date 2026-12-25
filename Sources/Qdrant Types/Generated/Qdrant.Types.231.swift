public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationDurationStatistics: Hashable, Sendable, JSON.Coded {
        public var count: UInt
        public var failCount: UInt?
        public var avgDurationMicros: Double?
        public var minDurationMicros: Double?
        public var maxDurationMicros: Double?
        public var totalDurationMicros: UInt64?
        public var lastResponded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            count: UInt,
            failCount: UInt? = nil,
            avgDurationMicros: Double? = nil,
            minDurationMicros: Double? = nil,
            maxDurationMicros: Double? = nil,
            totalDurationMicros: UInt64? = nil,
            lastResponded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.count = count
            self.failCount = failCount
            self.avgDurationMicros = avgDurationMicros
            self.minDurationMicros = minDurationMicros
            self.maxDurationMicros = maxDurationMicros
            self.totalDurationMicros = totalDurationMicros
            self.lastResponded = lastResponded
        }
    }
}
