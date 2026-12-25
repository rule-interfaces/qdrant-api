public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardGeneration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var start: Int64

        public init(id: String, start: Int64) {
            self.id = id
            self.start = start
        }
    }
}
