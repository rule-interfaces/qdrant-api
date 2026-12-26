public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowParams: Hashable, Sendable, JSON.Coded {
        public var base: Qdrant.Expression
        public var exponent: Qdrant.Expression

        public init(base: Qdrant.Expression, exponent: Qdrant.Expression) {
            self.base = base
            self.exponent = exponent
        }
    }
}
