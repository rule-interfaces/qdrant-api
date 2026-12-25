public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedIndexingStatus: Hashable, Sendable, JSON.Coded {
        public var configured: Bool
        public var enabled: Bool

        public init(configured: Bool, enabled: Bool) {
            self.configured = configured
            self.enabled = enabled
        }
    }
}
