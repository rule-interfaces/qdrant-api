public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DenseVectorNameConfig: Hashable, Sendable, JSON.Coded {
        public var dense: Qdrant.DenseVectorConfig

        public init(dense: Qdrant.DenseVectorConfig) {
            self.dense = dense
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorNameConfig: Hashable, Sendable, JSON.Coded {
        public var sparse: Qdrant.SparseVectorConfig

        public init(sparse: Qdrant.SparseVectorConfig) {
            self.sparse = sparse
        }
    }
}
