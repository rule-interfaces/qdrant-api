public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleQuery: Hashable, Sendable, JSON.Coded {
        public var sample: String

        public init(sample: String) {
            self.sample = sample
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelevanceFeedbackQuery: Hashable, Sendable, JSON.Coded {
        public var relevanceFeedback: Qdrant.RelevanceFeedbackInput

        public init(relevanceFeedback: Qdrant.RelevanceFeedbackInput) {
            self.relevanceFeedback = relevanceFeedback
        }
    }
}
