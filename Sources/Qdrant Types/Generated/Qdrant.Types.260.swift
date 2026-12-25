public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbsExpression: Hashable, Sendable, JSON.Coded {
        public var abs: Qdrant.Expression

        public init(abs: Qdrant.Expression) {
            self.abs = abs
        }
    }
}
