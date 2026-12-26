public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsensusConfigTelemetry: Hashable, Sendable, JSON.Coded {
        public var maxMessageQueueSize: UInt
        public var tickPeriodMs: UInt64
        public var bootstrapTimeoutSec: UInt64

        public init(maxMessageQueueSize: UInt, tickPeriodMs: UInt64, bootstrapTimeoutSec: UInt64) {
            self.maxMessageQueueSize = maxMessageQueueSize
            self.tickPeriodMs = tickPeriodMs
            self.bootstrapTimeoutSec = bootstrapTimeoutSec
        }
    }
}
