public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadIndexTelemetry: Hashable, Sendable, JSON.Coded {
        public var indexType: String
        public var pointsValuesCount: UInt
        public var pointsCount: UInt
        public var fieldName: String?
        public var histogramBucketSize: UInt?

        public init(indexType: String, pointsValuesCount: UInt, pointsCount: UInt, fieldName: String? = nil, histogramBucketSize: UInt? = nil) {
            self.indexType = indexType
            self.pointsValuesCount = pointsValuesCount
            self.pointsCount = pointsCount
            self.fieldName = fieldName
            self.histogramBucketSize = histogramBucketSize
        }
    }
}
