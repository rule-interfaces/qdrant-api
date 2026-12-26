public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dbsf: Hashable, Sendable, JSON.Coded {
        public var weights: [Double]?

        public init(weights: [Double]? = nil) {
            self.weights = weights
        }
    }
}
