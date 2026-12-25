public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoLineString: Hashable, Sendable, JSON.Coded {
        public var points: [Qdrant.GeoPoint]

        public init(points: [Qdrant.GeoPoint]) {
            self.points = points
        }
    }
}
