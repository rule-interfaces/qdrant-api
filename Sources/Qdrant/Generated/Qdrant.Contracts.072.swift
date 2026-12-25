public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Aliases: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Aliases {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Aliases.Reply.Get { try await self.contract.collections.aliases.get(collectionName: self.collectionName) }
}
