public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SumExpression: Hashable, Sendable, JSON.Coded {
        public var sum: [Qdrant.Expression]

        public init(sum: [Qdrant.Expression]) {
            self.sum = sum
        }
    }
}
