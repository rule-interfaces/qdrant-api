public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Optimizations: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var optimizations: Qdrant.Path.Collection.Optimizations { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Optimizations {
    public func get(with: String? = nil, completedLimit: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Optimizations.Reply.Get {
        try await self.contract.collections.optimizations.get(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Optimizations.Request.GetQuery(with: with, completedLimit: completedLimit)
        )
    }
}
