public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetValueHit: Hashable, Sendable, JSON.Coded {
        public var value: Qdrant.FacetValue
        public var count: UInt

        public init(value: Qdrant.FacetValue, count: UInt) {
            self.value = value
            self.count = count
        }
    }
}
