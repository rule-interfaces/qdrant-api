public import Qdrant_Types

extension Qdrant.Path.Collections {
    public struct Aliases: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Collections {
    public var aliases: Qdrant.Path.Collections.Aliases { .init(contract: contract) }
}

extension Qdrant.Path.Collections.Aliases {
    public func create(actions: [Qdrant.AliasOperations], timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Aliases.Reply.Create {
        try await self.contract.collections.aliases.create(
            QdrantContracts.API.Collections.Aliases.Request.CreateQuery(timeout: timeout),
            QdrantContracts.API.Collections.Aliases.Request.Create(actions: actions)
        )
    }
}
