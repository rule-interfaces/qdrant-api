public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinShould: Hashable, Sendable, JSON.Coded {
        public var conditions: [Qdrant.Condition]
        public var minCount: UInt

        public init(conditions: [Qdrant.Condition], minCount: UInt) {
            self.conditions = conditions
            self.minCount = minCount
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardKeyWithFallback: Hashable, Sendable, JSON.Coded {
        public var target: Qdrant.ShardKey
        public var fallback: Qdrant.ShardKey

        public init(target: Qdrant.ShardKey, fallback: Qdrant.ShardKey) {
            self.target = target
            self.fallback = fallback
        }
    }
}
