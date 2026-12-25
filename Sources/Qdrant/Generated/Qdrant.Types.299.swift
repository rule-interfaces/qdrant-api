public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardUpdateQueueInfo: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var opNum: Int64?
        public var deferredPoints: Int64?

        public init(length: Int64, opNum: Int64? = nil, deferredPoints: Int64? = nil) {
            self.length = length
            self.opNum = opNum
            self.deferredPoints = deferredPoints
        }
    }
}
