public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageSendErrors: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var latestError: String?
        public var latestErrorTimestamp: String?

        public init(count: Int64, latestError: String? = nil, latestErrorTimestamp: String? = nil) {
            self.count = count
            self.latestError = latestError
            self.latestErrorTimestamp = latestErrorTimestamp
        }
    }
}
