public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatetimeRange: Hashable, Sendable, JSON.Coded {
        public var lt: String?
        public var gt: String?
        public var gte: String?
        public var lte: String?

        public init(lt: String? = nil, gt: String? = nil, gte: String? = nil, lte: String? = nil) {
            self.lt = lt
            self.gt = gt
            self.gte = gte
            self.lte = lte
        }
    }
}
