public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P2pConfigTelemetry: Hashable, Sendable, JSON.Coded {
        public var connectionPoolSize: UInt

        public init(connectionPoolSize: UInt) {
            self.connectionPoolSize = connectionPoolSize
        }
    }
}
