public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsAggregatedTelemetry: Hashable, Sendable, JSON.Coded {
        public var vectors: UInt
        public var optimizersStatus: Qdrant.OptimizersStatus
        public var params: Qdrant.CollectionParams

        public init(vectors: UInt, optimizersStatus: Qdrant.OptimizersStatus, params: Qdrant.CollectionParams) {
            self.vectors = vectors
            self.optimizersStatus = optimizersStatus
            self.params = params
        }
    }
}
