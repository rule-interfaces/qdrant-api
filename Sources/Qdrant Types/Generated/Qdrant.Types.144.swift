public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgressTree: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var durationSec: Double?
        public var done: UInt64?
        public var total: UInt64?
        public var children: [Qdrant.ProgressTree]?

        public init(
            name: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            durationSec: Double? = nil,
            done: UInt64? = nil,
            total: UInt64? = nil,
            children: [Qdrant.ProgressTree]? = nil
        ) {
            self.name = name
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.durationSec = durationSec
            self.done = done
            self.total = total
            self.children = children
        }
    }
}
