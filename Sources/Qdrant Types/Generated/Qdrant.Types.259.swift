public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxExpression: Hashable, Sendable, JSON.Coded {
        public var max: [Qdrant.Expression]

        public init(max: [Qdrant.Expression]) {
            self.max = max
        }
    }
}
