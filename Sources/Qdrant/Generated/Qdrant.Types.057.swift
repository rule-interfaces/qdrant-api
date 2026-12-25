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
