public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bm25Scoring: Hashable, Sendable, JSON.Coded {
        public var bm25: Qdrant.Bm25Params

        public init(bm25: Qdrant.Bm25Params) {
            self.bm25 = bm25
        }
    }
}
