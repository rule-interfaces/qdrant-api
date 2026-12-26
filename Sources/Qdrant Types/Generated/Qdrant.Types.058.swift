public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAliasOperation: Hashable, Sendable, JSON.Coded {
        public var deleteAlias: Qdrant.DeleteAlias

        public init(deleteAlias: Qdrant.DeleteAlias) {
            self.deleteAlias = deleteAlias
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenameAliasOperation: Hashable, Sendable, JSON.Coded {
        public var renameAlias: Qdrant.RenameAlias

        public init(renameAlias: Qdrant.RenameAlias) {
            self.renameAlias = renameAlias
        }
    }
}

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
