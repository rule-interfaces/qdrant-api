public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelevanceFeedbackInput: Hashable, Sendable, JSON.Coded {
        public var target: Qdrant.VectorInput
        public var feedback: [Qdrant.FeedbackItem]
        public var strategy: Qdrant.NaiveFeedbackStrategy

        public init(target: Qdrant.VectorInput, feedback: [Qdrant.FeedbackItem], strategy: Qdrant.NaiveFeedbackStrategy) {
            self.target = target
            self.feedback = feedback
            self.strategy = strategy
        }
    }
}
