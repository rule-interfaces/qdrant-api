public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowExpression: Hashable, Sendable, JSON.Coded {
        public var pow: Qdrant.PowParams

        public init(pow: Qdrant.PowParams) {
            self.pow = pow
        }
    }
}
