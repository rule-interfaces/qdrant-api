public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizersConfigDiff: Hashable, Sendable, JSON.Coded {
        public var deletedThreshold: Double?
        public var vacuumMinVectorNumber: Int64?
        public var defaultSegmentNumber: Int64?
        public var maxSegmentSize: Int64?
        public var memmapThreshold: Int64?
        public var indexingThreshold: Int64?
        public var flushIntervalSec: Int64?
        public var maxOptimizationThreads: Qdrant.OptimizersConfigDiff.MaxOptimizationThreads?
        public var preventUnoptimized: Bool?

        public init(
            deletedThreshold: Double? = nil,
            vacuumMinVectorNumber: Int64? = nil,
            defaultSegmentNumber: Int64? = nil,
            maxSegmentSize: Int64? = nil,
            memmapThreshold: Int64? = nil,
            indexingThreshold: Int64? = nil,
            flushIntervalSec: Int64? = nil,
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

extension Qdrant.OptimizersConfigDiff {
    public enum MaxOptimizationThreads: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.MaxOptimizationThreads)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.MaxOptimizationThreads.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.MaxOptimizationThreads.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
