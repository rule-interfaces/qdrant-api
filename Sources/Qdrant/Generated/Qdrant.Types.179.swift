public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizersConfig: Hashable, Sendable, JSON.Coded {
        public var defaultSegmentNumber: Int64
        public var flushIntervalSec: Int64
        public var deletedThreshold: Double?
        public var vacuumMinVectorNumber: Int64?
        public var maxSegmentSize: Int64?
        public var memmapThreshold: Int64?
        public var indexingThreshold: Int64?
        public var maxOptimizationThreads: Int64?
        public var preventUnoptimized: Bool?

        public init(
            defaultSegmentNumber: Int64,
            flushIntervalSec: Int64,
            deletedThreshold: Double? = nil,
            vacuumMinVectorNumber: Int64? = nil,
            maxSegmentSize: Int64? = nil,
            memmapThreshold: Int64? = nil,
            indexingThreshold: Int64? = nil,
            maxOptimizationThreads: Int64? = nil,
            preventUnoptimized: Bool? = nil
        ) {
            self.defaultSegmentNumber = defaultSegmentNumber
            self.flushIntervalSec = flushIntervalSec
            self.deletedThreshold = deletedThreshold
            self.vacuumMinVectorNumber = vacuumMinVectorNumber
            self.maxSegmentSize = maxSegmentSize
            self.memmapThreshold = memmapThreshold
            self.indexingThreshold = indexingThreshold
            self.maxOptimizationThreads = maxOptimizationThreads
            self.preventUnoptimized = preventUnoptimized
        }
    }
}
