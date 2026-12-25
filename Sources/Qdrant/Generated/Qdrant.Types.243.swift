public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchTextAny: Hashable, Sendable, JSON.Coded {
        public var textAny: String

        public init(textAny: String) {
            self.textAny = textAny
        }
    }
}
