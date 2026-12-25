public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountResult: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}
