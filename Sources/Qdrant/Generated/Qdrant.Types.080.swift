public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearPayloadOperation: Hashable, Sendable, JSON.Coded {
        public var clearPayload: Qdrant.PointsSelector

        public init(clearPayload: Qdrant.PointsSelector) {
            self.clearPayload = clearPayload
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVectorsOperation: Hashable, Sendable, JSON.Coded {
        public var updateVectors: Qdrant.UpdateVectors

        public init(updateVectors: Qdrant.UpdateVectors) {
            self.updateVectors = updateVectors
        }
    }
}
