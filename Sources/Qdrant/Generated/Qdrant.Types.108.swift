public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeMultivector: Hashable, Sendable, JSON.Coded {
        public var maxVectors: Int64?

        public init(maxVectors: Int64? = nil) {
            self.maxVectors = maxVectors
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeSparse: Hashable, Sendable, JSON.Coded {
        public var maxLength: Int64?

        public init(maxLength: Int64? = nil) {
            self.maxLength = maxLength
        }
    }
}
