public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextPair: Hashable, Sendable, JSON.Coded {
        public var positive: Qdrant.VectorInput
        public var negative: Qdrant.VectorInput

        public init(positive: Qdrant.VectorInput, negative: Qdrant.VectorInput) {
            self.positive = positive
            self.negative = negative
        }
    }
}
