public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardCleanStatusFailedTelemetry: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}
