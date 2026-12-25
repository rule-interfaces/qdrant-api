public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoPolygon: Hashable, Sendable, JSON.Coded {
        public var exterior: Qdrant.GeoLineString
        public var interiors: [Qdrant.GeoLineString]?

        public init(exterior: Qdrant.GeoLineString, interiors: [Qdrant.GeoLineString]? = nil) {
            self.exterior = exterior
            self.interiors = interiors
        }
    }
}
