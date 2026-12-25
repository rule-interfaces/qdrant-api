public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardHistory: Hashable, Sendable, JSON.Coded {
        public var version: UInt64
        public var generations: [Qdrant.ShardGeneration]

        public init(version: UInt64, generations: [Qdrant.ShardGeneration]) {
            self.version = version
            self.generations = generations
        }
    }
}
