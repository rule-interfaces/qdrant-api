public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAlias: Hashable, Sendable, JSON.Coded {
        public var aliasName: String

        public init(aliasName: String) {
            self.aliasName = aliasName
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenameAlias: Hashable, Sendable, JSON.Coded {
        public var oldAliasName: String
        public var newAliasName: String

        public init(oldAliasName: String, newAliasName: String) {
            self.oldAliasName = oldAliasName
            self.newAliasName = newAliasName
        }
    }
}
