public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P2pConfigTelemetry: Hashable, Sendable, JSON.Coded {
        public var connectionPoolSize: Int64

        public init(connectionPoolSize: Int64) {
            self.connectionPoolSize = connectionPoolSize
        }
    }
}
