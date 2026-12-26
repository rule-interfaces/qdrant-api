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
    public func create(
        _ query: QdrantContracts.API.Collections.Aliases.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Aliases.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Aliases.Reply.Create {
        try await self.contract.collections.aliases.create(query, request)
    }
}
