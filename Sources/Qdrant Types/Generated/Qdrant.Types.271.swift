public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackItem: Hashable, Sendable, JSON.Coded {
        public var example: Qdrant.VectorInput
        public var score: Double

        public init(example: Qdrant.VectorInput, score: Double) {
            self.example = example
            self.score = score
        }
    }
}
