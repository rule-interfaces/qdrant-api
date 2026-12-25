public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVector: Hashable, Sendable, JSON.Coded {
        public var indices: [Int64]
        public var values: [Double]

        public init(indices: [Int64], values: [Double]) {
            self.indices = indices
            self.values = values
        }
    }
}
