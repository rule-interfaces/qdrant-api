public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeSparseOutput: Hashable, Sendable, JSON.Coded {
        public var maxLength: Int64?

        public init(maxLength: Int64? = nil) {
            self.maxLength = maxLength
        }
    }
}
