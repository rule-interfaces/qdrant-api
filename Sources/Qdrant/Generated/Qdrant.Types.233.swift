public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsensusConfigTelemetry: Hashable, Sendable, JSON.Coded {
        public var maxMessageQueueSize: Int64
        public var tickPeriodMs: Int64
        public var bootstrapTimeoutSec: Int64

        public init(maxMessageQueueSize: Int64, tickPeriodMs: Int64, bootstrapTimeoutSec: Int64) {
            self.maxMessageQueueSize = maxMessageQueueSize
            self.tickPeriodMs = tickPeriodMs
            self.bootstrapTimeoutSec = bootstrapTimeoutSec
        }
    }
}
