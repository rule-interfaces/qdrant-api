public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadIndexTelemetry: Hashable, Sendable, JSON.Coded {
        public var indexType: String
        public var pointsValuesCount: Int64
        public var pointsCount: Int64
        public var fieldName: String?
        public var histogramBucketSize: Int64?

        public init(indexType: String, pointsValuesCount: Int64, pointsCount: Int64, fieldName: String? = nil, histogramBucketSize: Int64? = nil) {
            self.indexType = indexType
            self.pointsValuesCount = pointsValuesCount
            self.pointsCount = pointsCount
            self.fieldName = fieldName
            self.histogramBucketSize = histogramBucketSize
        }
    }
}
