public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpExpression: Hashable, Sendable, JSON.Coded {
        public var exp: Qdrant.Expression

        public init(exp: Qdrant.Expression) {
            self.exp = exp
        }
    }
}
