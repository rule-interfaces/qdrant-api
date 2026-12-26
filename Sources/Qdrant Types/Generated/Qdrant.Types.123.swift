public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PeerQuotaUsage: Hashable, Sendable, JSON.Coded {
        public var exceeded: Bool
        public var residentMemoryPercent: Int64?
        public var diskUsagePercent: Int64?

        public init(exceeded: Bool, residentMemoryPercent: Int64? = nil, diskUsagePercent: Int64? = nil) {
            self.exceeded = exceeded
            self.residentMemoryPercent = residentMemoryPercent
            self.diskUsagePercent = diskUsagePercent
        }
    }
}
