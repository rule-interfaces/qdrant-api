public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slice: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var index: Int64

        public init(total: Int64, index: Int64) {
            self.total = total
            self.index = index
        }
    }
}
