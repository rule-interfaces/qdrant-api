public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardCleanStatusProgressTelemetry: Hashable, Sendable, JSON.Coded {
        public var deletedPoints: Int64

        public init(deletedPoints: Int64) {
            self.deletedPoints = deletedPoints
        }
    }
}
