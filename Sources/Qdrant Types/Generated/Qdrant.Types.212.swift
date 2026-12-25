public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NestedValue: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var filter: Qdrant.Filter

        public init(key: String, filter: Qdrant.Filter) {
            self.key = key
            self.filter = filter
        }
    }
}
