public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelUsage: Hashable, Sendable, JSON.Coded {
        public var tokens: Int64

        public init(tokens: Int64) {
            self.tokens = tokens
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAlias: Hashable, Sendable, JSON.Coded {
        public var collectionName: String
        public var aliasName: String

        public init(collectionName: String, aliasName: String) {
            self.collectionName = collectionName
            self.aliasName = aliasName
        }
    }
}
