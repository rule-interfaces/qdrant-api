public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Aliases: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var aliases: Qdrant.Path.Collection.Aliases { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Aliases {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Aliases.Reply.Get { try await self.contract.collections.aliases.get(collectionName: self.collectionName) }
}
