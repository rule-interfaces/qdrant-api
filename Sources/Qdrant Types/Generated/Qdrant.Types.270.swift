public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinDecayExpression: Hashable, Sendable, JSON.Coded {
        public var linDecay: Qdrant.DecayParamsExpression

        public init(linDecay: Qdrant.DecayParamsExpression) {
            self.linDecay = linDecay
        }
    }
}
