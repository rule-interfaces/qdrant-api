public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationDurationStatistics: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var failCount: Int64?
        public var avgDurationMicros: Double?
        public var minDurationMicros: Double?
        public var maxDurationMicros: Double?
        public var totalDurationMicros: Int64?
        public var lastResponded: String?

        public init(
            count: Int64,
            failCount: Int64? = nil,
            avgDurationMicros: Double? = nil,
            minDurationMicros: Double? = nil,
            maxDurationMicros: Double? = nil,
            totalDurationMicros: Int64? = nil,
            lastResponded: String? = nil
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
