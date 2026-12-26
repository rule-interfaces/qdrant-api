public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Exists: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var exists: Qdrant.Path.Collection.Exists { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Exists {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Exists.Reply.Get { try await self.contract.collections.exists.get(collectionName: self.collectionName) }
}
