public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasDescription: Hashable, Sendable, JSON.Coded {
        public var aliasName: String
        public var collectionName: String

        public init(aliasName: String, collectionName: String) {
            self.aliasName = aliasName
            self.collectionName = collectionName
        }
    }
}
