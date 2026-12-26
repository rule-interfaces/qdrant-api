public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountResult: Hashable, Sendable, JSON.Coded {
        public var count: UInt

        public init(count: UInt) {
            self.count = count
        }
    }
}
