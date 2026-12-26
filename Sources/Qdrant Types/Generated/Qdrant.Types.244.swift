public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchPrefix: Hashable, Sendable, JSON.Coded {
        public var prefix: String

        public init(prefix: String) {
            self.prefix = prefix
        }
    }
}
