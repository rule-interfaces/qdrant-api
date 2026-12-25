public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentTelemetry: Hashable, Sendable, JSON.Coded {
        public var info: Qdrant.SegmentInfo
        public var config: Qdrant.SegmentConfig
        public var vectorIndexSearches: [Qdrant.VectorIndexSearchesTelemetry]
        public var payloadFieldIndices: [Qdrant.PayloadIndexTelemetry]

        public init(info: Qdrant.SegmentInfo, config: Qdrant.SegmentConfig, vectorIndexSearches: [Qdrant.VectorIndexSearchesTelemetry], payloadFieldIndices: [Qdrant.PayloadIndexTelemetry]) {
            self.info = info
            self.config = config
            self.vectorIndexSearches = vectorIndexSearches
            self.payloadFieldIndices = payloadFieldIndices
        }
    }
}
