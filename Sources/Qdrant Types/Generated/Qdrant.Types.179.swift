public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalConfig: Hashable, Sendable, JSON.Coded {
        public var walCapacityMb: UInt
        public var walSegmentsAhead: UInt
        public var walRetainClosed: UInt?

        public init(walCapacityMb: UInt, walSegmentsAhead: UInt, walRetainClosed: UInt? = nil) {
            self.walCapacityMb = walCapacityMb
            self.walSegmentsAhead = walSegmentsAhead
            self.walRetainClosed = walRetainClosed
        }
    }
}
