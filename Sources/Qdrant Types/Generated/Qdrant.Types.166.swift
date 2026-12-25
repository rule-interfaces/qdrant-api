public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaQuery: Hashable, Sendable, JSON.Coded {
        public var formula: Qdrant.Expression
        public var defaults: JSON?

        public init(formula: Qdrant.Expression, defaults: JSON? = nil) {
            self.formula = formula
            self.defaults = defaults
        }
    }
}
