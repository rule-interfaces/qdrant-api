public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageSendErrors: Hashable, Sendable, JSON.Coded {
        public var count: UInt
        public var latestError: String?
        public var latestErrorTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(count: UInt, latestError: String? = nil, latestErrorTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.count = count
            self.latestError = latestError
            self.latestErrorTimestamp = latestErrorTimestamp
        }
    }
}
