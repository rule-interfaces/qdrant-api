public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Exists: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Exists {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Exists.Reply.Get { try await self.contract.collections.exists.get(collectionName: self.collectionName) }
}
