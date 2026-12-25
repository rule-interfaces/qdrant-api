public import Qdrant_Types

extension Qdrant.Path {
    public struct Collections: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Collections {
    public var aliases: Qdrant.Path.Collections.Aliases { .init(contract: contract) }

    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Get { try await self.contract.collections.get() }
}
