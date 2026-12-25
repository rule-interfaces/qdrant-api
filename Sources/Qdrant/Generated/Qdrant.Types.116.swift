public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotaTelemetry: Hashable, Sendable, JSON.Coded {
        public var config: Qdrant.QuotaConfig
        public var exceeded: Qdrant.QuotaExceeded

        public init(config: Qdrant.QuotaConfig, exceeded: Qdrant.QuotaExceeded) {
            self.config = config
            self.exceeded = exceeded
        }
    }
}
