public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalConfig: Hashable, Sendable, JSON.Coded {
        public var walCapacityMb: Int64
        public var walSegmentsAhead: Int64
        public var walRetainClosed: Int64?

        public init(walCapacityMb: Int64, walSegmentsAhead: Int64, walRetainClosed: Int64? = nil) {
            self.walCapacityMb = walCapacityMb
            self.walSegmentsAhead = walSegmentsAhead
            self.walRetainClosed = walRetainClosed
        }
    }
}
