public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiVectorConfig: Hashable, Sendable, JSON.Coded {
        public var comparator: String

        public init(comparator: String) {
            self.comparator = comparator
        }
    }
}
