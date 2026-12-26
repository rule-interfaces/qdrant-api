public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mmr: Hashable, Sendable, JSON.Coded {
        public var diversity: Double?
        public var candidatesLimit: UInt?

        public init(diversity: Double? = nil, candidatesLimit: UInt? = nil) {
            self.diversity = diversity
            self.candidatesLimit = candidatesLimit
        }
    }
}
