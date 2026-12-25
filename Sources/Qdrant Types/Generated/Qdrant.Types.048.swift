public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetResponse: Hashable, Sendable, JSON.Coded {
        public var hits: [Qdrant.FacetValueHit]

        public init(hits: [Qdrant.FacetValueHit]) {
            self.hits = hits
        }
    }
}
