public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardCleanStatusProgressTelemetry: Hashable, Sendable, JSON.Coded {
        public var deletedPoints: UInt

        public init(deletedPoints: UInt) {
            self.deletedPoints = deletedPoints
        }
    }
}
