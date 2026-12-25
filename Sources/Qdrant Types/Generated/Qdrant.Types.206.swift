public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoBoundingBox: Hashable, Sendable, JSON.Coded {
        public var topLeft: Qdrant.GeoPoint
        public var bottomRight: Qdrant.GeoPoint

        public init(topLeft: Qdrant.GeoPoint, bottomRight: Qdrant.GeoPoint) {
            self.topLeft = topLeft
            self.bottomRight = bottomRight
        }
    }
}
