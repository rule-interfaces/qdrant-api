public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mmr: Hashable, Sendable, JSON.Coded {
        public var diversity: Double?
        public var candidatesLimit: Int64?

        public init(diversity: Double? = nil, candidatesLimit: Int64? = nil) {
            self.diversity = diversity
            self.candidatesLimit = candidatesLimit
        }
    }
}
