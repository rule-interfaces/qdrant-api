public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IsEmptyCondition: Hashable, Sendable, JSON.Coded {
        public var isEmpty: Qdrant.PayloadField

        public init(isEmpty: Qdrant.PayloadField) {
            self.isEmpty = isEmpty
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IsNullCondition: Hashable, Sendable, JSON.Coded {
        public var isNull: Qdrant.PayloadField

        public init(isNull: Qdrant.PayloadField) {
            self.isNull = isNull
        }
    }
}
