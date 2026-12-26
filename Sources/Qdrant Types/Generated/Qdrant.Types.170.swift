public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelevanceFeedbackQuery: Hashable, Sendable, JSON.Coded {
        public var relevanceFeedback: Qdrant.RelevanceFeedbackInput

        public init(relevanceFeedback: Qdrant.RelevanceFeedbackInput) {
            self.relevanceFeedback = relevanceFeedback
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextQuery: Hashable, Sendable, JSON.Coded {
        public var text: Qdrant.TextInterface

        public init(text: Qdrant.TextInterface) {
            self.text = text
        }
    }
}
