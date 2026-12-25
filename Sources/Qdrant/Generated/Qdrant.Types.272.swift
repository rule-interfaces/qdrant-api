public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpDecayExpression: Hashable, Sendable, JSON.Coded {
        public var expDecay: Qdrant.DecayParamsExpression

        public init(expDecay: Qdrant.DecayParamsExpression) {
            self.expDecay = expDecay
        }
    }
}
