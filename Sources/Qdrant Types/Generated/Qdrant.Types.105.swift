public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeMultivector: Hashable, Sendable, JSON.Coded {
        public var maxVectors: UInt?

        public init(maxVectors: UInt? = nil) {
            self.maxVectors = maxVectors
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeSparse: Hashable, Sendable, JSON.Coded {
        public var maxLength: UInt?

        public init(maxLength: UInt? = nil) {
            self.maxLength = maxLength
        }
    }
}
