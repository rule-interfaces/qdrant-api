public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slice: Hashable, Sendable, JSON.Coded {
        public var total: UInt32
        public var index: UInt32

        public init(total: UInt32, index: UInt32) {
            self.total = total
            self.index = index
        }
    }
}
