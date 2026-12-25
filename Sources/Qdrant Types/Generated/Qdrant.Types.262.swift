public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqrtExpression: Hashable, Sendable, JSON.Coded {
        public var sqrt: Qdrant.Expression

        public init(sqrt: Qdrant.Expression) {
            self.sqrt = sqrt
        }
    }
}
