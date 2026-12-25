public import JSON

extension Qdrant {
    public enum AliasOperations: Hashable, Sendable, JSON.Coded {
        indirect case createAliasOperation(Qdrant.CreateAliasOperation)
        indirect case deleteAliasOperation(Qdrant.DeleteAliasOperation)
        indirect case renameAliasOperation(Qdrant.RenameAliasOperation)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["create_alias"]) { return .createAliasOperation(try Qdrant.CreateAliasOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["delete_alias"]) { return .deleteAliasOperation(try Qdrant.DeleteAliasOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["rename_alias"]) { return .renameAliasOperation(try Qdrant.RenameAliasOperation.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createAliasOperation(let value): try Qdrant.CreateAliasOperation.coder.json(value)
                    case .deleteAliasOperation(let value): try Qdrant.DeleteAliasOperation.coder.json(value)
                    case .renameAliasOperation(let value): try Qdrant.RenameAliasOperation.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
