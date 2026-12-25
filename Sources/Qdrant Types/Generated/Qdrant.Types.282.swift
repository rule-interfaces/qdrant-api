public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoDistanceParams: Hashable, Sendable, JSON.Coded {
        public var origin: Qdrant.GeoPoint
        public var to: String

        public init(origin: Qdrant.GeoPoint, to: String) {
            self.origin = origin
            self.to = to
        }
    }
}
