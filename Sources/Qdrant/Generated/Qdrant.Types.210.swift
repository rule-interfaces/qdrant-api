public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoRadius: Hashable, Sendable, JSON.Coded {
        public var center: Qdrant.GeoPoint
        public var radius: Double

        public init(center: Qdrant.GeoPoint, radius: Double) {
            self.center = center
            self.radius = radius
        }
    }
}
