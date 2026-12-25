public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NaiveFeedbackStrategy: Hashable, Sendable, JSON.Coded {
        public var naive: Qdrant.NaiveFeedbackStrategyParams

        public init(naive: Qdrant.NaiveFeedbackStrategyParams) {
            self.naive = naive
        }
    }
}
