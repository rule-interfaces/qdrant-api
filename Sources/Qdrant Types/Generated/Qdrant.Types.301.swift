public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndexSearchesTelemetry: Hashable, Sendable, JSON.Coded {
        public var unfilteredPlain: Qdrant.OperationDurationStatistics
        public var unfilteredHnsw: Qdrant.OperationDurationStatistics
        public var unfilteredSparse: Qdrant.OperationDurationStatistics
        public var filteredPlain: Qdrant.OperationDurationStatistics
        public var filteredSmallCardinality: Qdrant.OperationDurationStatistics
        public var filteredLargeCardinality: Qdrant.OperationDurationStatistics
        public var filteredExact: Qdrant.OperationDurationStatistics
        public var filteredSparse: Qdrant.OperationDurationStatistics
        public var unfilteredExact: Qdrant.OperationDurationStatistics
        public var indexName: String?
        public var filteredAcorn: Qdrant.OperationDurationStatistics?

        @inline(never)
        public init(
            unfilteredPlain: Qdrant.OperationDurationStatistics,
            unfilteredHnsw: Qdrant.OperationDurationStatistics,
            unfilteredSparse: Qdrant.OperationDurationStatistics,
            filteredPlain: Qdrant.OperationDurationStatistics,
            filteredSmallCardinality: Qdrant.OperationDurationStatistics,
            filteredLargeCardinality: Qdrant.OperationDurationStatistics,
            filteredExact: Qdrant.OperationDurationStatistics,
            filteredSparse: Qdrant.OperationDurationStatistics,
            unfilteredExact: Qdrant.OperationDurationStatistics,
            indexName: String? = nil,
            filteredAcorn: Qdrant.OperationDurationStatistics? = nil
        ) {
            self.unfilteredPlain = unfilteredPlain
            self.unfilteredHnsw = unfilteredHnsw
            self.unfilteredSparse = unfilteredSparse
            self.filteredPlain = filteredPlain
            self.filteredSmallCardinality = filteredSmallCardinality
            self.filteredLargeCardinality = filteredLargeCardinality
            self.filteredExact = filteredExact
            self.filteredSparse = filteredSparse
            self.unfilteredExact = unfilteredExact
            self.indexName = indexName
            self.filteredAcorn = filteredAcorn
        }
    }
}
