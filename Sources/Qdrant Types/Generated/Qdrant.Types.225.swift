public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeSparseOutput: Hashable, Sendable, JSON.Coded {
        public var maxLength: UInt?

        public init(maxLength: UInt? = nil) {
            self.maxLength = maxLength
        }
    }
}
