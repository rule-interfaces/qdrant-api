public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeMultivectorOutput: Hashable, Sendable, JSON.Coded {
        public var maxVectors: UInt?

        public init(maxVectors: UInt? = nil) {
            self.maxVectors = maxVectors
        }
    }
}
