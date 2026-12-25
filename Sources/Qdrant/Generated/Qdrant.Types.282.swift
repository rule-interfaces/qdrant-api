public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardHistory: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var generations: [Qdrant.ShardGeneration]

        public init(version: Int64, generations: [Qdrant.ShardGeneration]) {
            self.version = version
            self.generations = generations
        }
    }
}
