public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GaussDecayExpression: Hashable, Sendable, JSON.Coded {
        public var gaussDecay: Qdrant.DecayParamsExpression

        public init(gaussDecay: Qdrant.DecayParamsExpression) {
            self.gaussDecay = gaussDecay
        }
    }
}
