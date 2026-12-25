public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LnExpression: Hashable, Sendable, JSON.Coded {
        public var ln: Qdrant.Expression

        public init(ln: Qdrant.Expression) {
            self.ln = ln
        }
    }
}
