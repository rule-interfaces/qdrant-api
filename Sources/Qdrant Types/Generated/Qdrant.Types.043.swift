public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizersConfigDiff: Hashable, Sendable, JSON.Coded {
        public var deletedThreshold: Double?
        public var vacuumMinVectorNumber: UInt?
        public var defaultSegmentNumber: UInt?
        public var maxSegmentSize: UInt?
        public var memmapThreshold: UInt?
        public var indexingThreshold: UInt?
        public var flushIntervalSec: UInt64?
        public var maxOptimizationThreads: Qdrant.OptimizersConfigDiff.MaxOptimizationThreads?
        public var preventUnoptimized: Bool?

        public init(
            deletedThreshold: Double? = nil,
            vacuumMinVectorNumber: UInt? = nil,
            defaultSegmentNumber: UInt? = nil,
            maxSegmentSize: UInt? = nil,
            memmapThreshold: UInt? = nil,
            indexingThreshold: UInt? = nil,
            flushIntervalSec: UInt64? = nil,
            maxOptimizationThreads: Qdrant.OptimizersConfigDiff.MaxOptimizationThreads? = nil,
            preventUnoptimized: Bool? = nil
        ) {
            self.deletedThreshold = deletedThreshold
            self.vacuumMinVectorNumber = vacuumMinVectorNumber
            self.defaultSegmentNumber = defaultSegmentNumber
            self.maxSegmentSize = maxSegmentSize
            self.memmapThreshold = memmapThreshold
            self.indexingThreshold = indexingThreshold
            self.flushIntervalSec = flushIntervalSec
            self.maxOptimizationThreads = maxOptimizationThreads
            self.preventUnoptimized = preventUnoptimized
        }
    }
}

extension Qdrant.OptimizersConfigDiff.MaxOptimizationThreads {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .maxOptimizationThreads(try Qdrant.MaxOptimizationThreads.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .maxOptimizationThreads(let value): try Qdrant.MaxOptimizationThreads.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.OptimizersConfigDiff {
    public enum MaxOptimizationThreads: Hashable, Sendable, JSON.Coded {
        indirect case maxOptimizationThreads(Qdrant.MaxOptimizationThreads)
        indirect case any(JSON)
        case other(JSON)
    }
}
