public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinExpression: Hashable, Sendable, JSON.Coded {
        public var min: [Qdrant.Expression]

        public init(min: [Qdrant.Expression]) {
            self.min = min
        }
    }
}
