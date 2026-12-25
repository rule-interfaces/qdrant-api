public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverwritePayloadOperation: Hashable, Sendable, JSON.Coded {
        public var overwritePayload: Qdrant.SetPayload

        public init(overwritePayload: Qdrant.SetPayload) {
            self.overwritePayload = overwritePayload
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePayloadOperation: Hashable, Sendable, JSON.Coded {
        public var deletePayload: Qdrant.DeletePayload

        public init(deletePayload: Qdrant.DeletePayload) {
            self.deletePayload = deletePayload
        }
    }
}
