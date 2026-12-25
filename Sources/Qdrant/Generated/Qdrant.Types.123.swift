public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotaConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxResidentMemoryPercent: Int64?
        public var maxDiskUsagePercent: Int64?
        public var releaseMarginPercent: Int64?

        public init(enabled: Bool? = nil, maxResidentMemoryPercent: Int64? = nil, maxDiskUsagePercent: Int64? = nil, releaseMarginPercent: Int64? = nil) {
            self.enabled = enabled
            self.maxResidentMemoryPercent = maxResidentMemoryPercent
            self.maxDiskUsagePercent = maxDiskUsagePercent
            self.releaseMarginPercent = releaseMarginPercent
        }
    }
}
