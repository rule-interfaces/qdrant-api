public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelUsage: Hashable, Sendable, JSON.Coded {
        public var tokens: UInt64

        public init(tokens: UInt64) {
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
