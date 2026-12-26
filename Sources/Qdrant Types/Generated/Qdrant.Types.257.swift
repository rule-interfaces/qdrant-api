public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultExpression: Hashable, Sendable, JSON.Coded {
        public var mult: [Qdrant.Expression]

        public init(mult: [Qdrant.Expression]) {
            self.mult = mult
        }
    }
}
