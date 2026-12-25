public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetValueHit: Hashable, Sendable, JSON.Coded {
        public var value: Qdrant.FacetValue
        public var count: Int64

        public init(value: Qdrant.FacetValue, count: Int64) {
            self.value = value
            self.count = count
        }
    }
}
