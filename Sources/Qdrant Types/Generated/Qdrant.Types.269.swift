public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcoshExpression: Hashable, Sendable, JSON.Coded {
        public var acosh: Qdrant.Expression

        public init(acosh: Qdrant.Expression) {
            self.acosh = acosh
        }
    }
}
