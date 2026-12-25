public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotaUsage: Hashable, Sendable, JSON.Coded {
        public var residentMemoryPercent: Int64?
        public var diskUsagePercent: Int64?

        public init(residentMemoryPercent: Int64? = nil, diskUsagePercent: Int64? = nil) {
            self.residentMemoryPercent = residentMemoryPercent
            self.diskUsagePercent = diskUsagePercent
        }
    }
}
