public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizersConfig: Hashable, Sendable, JSON.Coded {
        public var defaultSegmentNumber: UInt
        public var flushIntervalSec: UInt64
        public var deletedThreshold: Double?
        public var vacuumMinVectorNumber: UInt?
        public var maxSegmentSize: UInt?
        public var memmapThreshold: UInt?
        public var indexingThreshold: UInt?
        public var maxOptimizationThreads: UInt?
        public var preventUnoptimized: Bool?

        public init(
            defaultSegmentNumber: UInt,
            flushIntervalSec: UInt64,
            deletedThreshold: Double? = nil,
            vacuumMinVectorNumber: UInt? = nil,
            maxSegmentSize: UInt? = nil,
            memmapThreshold: UInt? = nil,
            indexingThreshold: UInt? = nil,
            maxOptimizationThreads: UInt? = nil,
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
