public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchPhrase: Hashable, Sendable, JSON.Coded {
        public var phrase: String

        public init(phrase: String) {
            self.phrase = phrase
        }
    }
}
