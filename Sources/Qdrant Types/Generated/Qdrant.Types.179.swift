public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiVectorConfig: Hashable, Sendable, JSON.Coded {
        public let comparator: Qdrant.MultiVectorConfig.Comparator

        public init() {
            self.comparator = .maxSim
        }

        private init(comparator: Qdrant.MultiVectorConfig.Comparator) {
            self.comparator = comparator
        }
    }
}

extension Qdrant.MultiVectorConfig.Comparator {
    public var description: String { rawValue }
}

extension Qdrant.MultiVectorConfig {
    public enum Comparator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxSim = "max_sim"
    }
}
