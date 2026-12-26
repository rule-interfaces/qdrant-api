public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HasIdCondition: Hashable, Sendable, JSON.Coded {
        public var hasId: [Qdrant.ExtendedPointId]

        public init(hasId: [Qdrant.ExtendedPointId]) {
            self.hasId = hasId
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HasVectorCondition: Hashable, Sendable, JSON.Coded {
        public var hasVector: String

        public init(hasVector: String) {
            self.hasVector = hasVector
        }
    }
}
