public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rrf: Hashable, Sendable, JSON.Coded {
        public var k: Int64?
        public var weights: [Double]?

        public init(k: Int64? = nil, weights: [Double]? = nil) {
            self.k = k
            self.weights = weights
        }
    }
}
