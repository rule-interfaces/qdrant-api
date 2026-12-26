public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegExpression: Hashable, Sendable, JSON.Coded {
        public var neg: Qdrant.Expression

        public init(neg: Qdrant.Expression) {
            self.neg = neg
        }
    }
}
