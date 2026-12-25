public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DivParams: Hashable, Sendable, JSON.Coded {
        public var left: Qdrant.Expression
        public var right: Qdrant.Expression
        public var byZeroDefault: Double?

        public init(left: Qdrant.Expression, right: Qdrant.Expression, byZeroDefault: Double? = nil) {
            self.left = left
            self.right = right
            self.byZeroDefault = byZeroDefault
        }
    }
}
