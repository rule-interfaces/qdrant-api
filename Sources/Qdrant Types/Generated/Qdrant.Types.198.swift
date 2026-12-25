public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotaExceeded: Hashable, Sendable, JSON.Coded {
        public var residentMemory: Bool?
        public var diskUsage: Bool?

        public init(residentMemory: Bool? = nil, diskUsage: Bool? = nil) {
            self.residentMemory = residentMemory
            self.diskUsage = diskUsage
        }
    }
}
