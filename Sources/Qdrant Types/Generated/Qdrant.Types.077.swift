public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOperation: Hashable, Sendable, JSON.Coded {
        public var upsert: Qdrant.PointInsertOperations

        public init(upsert: Qdrant.PointInsertOperations) {
            self.upsert = upsert
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOperation: Hashable, Sendable, JSON.Coded {
        public var delete: Qdrant.PointsSelector

        public init(delete: Qdrant.PointsSelector) {
            self.delete = delete
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPayloadOperation: Hashable, Sendable, JSON.Coded {
        public var setPayload: Qdrant.SetPayload

        public init(setPayload: Qdrant.SetPayload) {
            self.setPayload = setPayload
        }
    }
}
