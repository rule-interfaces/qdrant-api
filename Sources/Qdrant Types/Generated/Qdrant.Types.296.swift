public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardUpdateQueueInfo: Hashable, Sendable, JSON.Coded {
        public var length: UInt
        public var opNum: UInt?
        public var deferredPoints: UInt?

        public init(length: UInt, opNum: UInt? = nil, deferredPoints: UInt? = nil) {
            self.length = length
            self.opNum = opNum
            self.deferredPoints = deferredPoints
        }
    }
}
