public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValuesCount: Hashable, Sendable, JSON.Coded {
        public var lt: Int64?
        public var gt: Int64?
        public var gte: Int64?
        public var lte: Int64?

        public init(lt: Int64? = nil, gt: Int64? = nil, gte: Int64? = nil, lte: Int64? = nil) {
            self.lt = lt
            self.gt = gt
            self.gte = gte
            self.lte = lte
        }
    }
}
