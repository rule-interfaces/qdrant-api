public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Range: Hashable, Sendable, JSON.Coded {
        public var lt: Double?
        public var gt: Double?
        public var gte: Double?
        public var lte: Double?

        public init(lt: Double? = nil, gt: Double? = nil, gte: Double? = nil, lte: Double? = nil) {
            self.lt = lt
            self.gt = gt
            self.gte = gte
            self.lte = lte
        }
    }
}
