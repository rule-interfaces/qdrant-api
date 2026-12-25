public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchValue: Hashable, Sendable, JSON.Coded {
        public var value: Qdrant.ValueVariants

        public init(value: Qdrant.ValueVariants) {
            self.value = value
        }
    }
}
