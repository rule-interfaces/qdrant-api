public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeMultivectorOutput: Hashable, Sendable, JSON.Coded {
        public var maxVectors: Int64?

        public init(maxVectors: Int64? = nil) {
            self.maxVectors = maxVectors
        }
    }
}
