public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchAny: Hashable, Sendable, JSON.Coded {
        public var any: Qdrant.AnyVariants

        public init(any: Qdrant.AnyVariants) {
            self.any = any
        }
    }
}
