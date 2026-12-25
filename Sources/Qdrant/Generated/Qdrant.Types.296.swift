public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bm25Params: Hashable, Sendable, JSON.Coded {
        public var k: Double?
        public var b: Double?

        public init(k: Double? = nil, b: Double? = nil) {
            self.k = k
            self.b = b
        }
    }
}
