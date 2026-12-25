public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchSubstring: Hashable, Sendable, JSON.Coded {
        public var substring: String

        public init(substring: String) {
            self.substring = substring
        }
    }
}
