public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValuesCount: Hashable, Sendable, JSON.Coded {
        public var lt: UInt?
        public var gt: UInt?
        public var gte: UInt?
        public var lte: UInt?

        public init(lt: UInt? = nil, gt: UInt? = nil, gte: UInt? = nil, lte: UInt? = nil) {
            self.lt = lt
            self.gt = gt
            self.gte = gte
            self.lte = lte
        }
    }
}
