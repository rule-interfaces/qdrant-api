public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextQuery: Hashable, Sendable, JSON.Coded {
        public var context: Qdrant.ContextInput

        public init(context: Qdrant.ContextInput) {
            self.context = context
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderByQuery: Hashable, Sendable, JSON.Coded {
        public var orderBy: Qdrant.OrderByInterface

        public init(orderBy: Qdrant.OrderByInterface) {
            self.orderBy = orderBy
        }
    }
}
