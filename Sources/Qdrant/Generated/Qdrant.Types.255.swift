public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoDistance: Hashable, Sendable, JSON.Coded {
        public var geoDistance: Qdrant.GeoDistanceParams

        public init(geoDistance: Qdrant.GeoDistanceParams) {
            self.geoDistance = geoDistance
        }
    }
}
