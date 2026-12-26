public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Batch: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var batch: Qdrant.Path.Collection.Points.Batch { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Batch {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Batch.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Batch.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Batch.Reply.Create {
        try await self.contract.collections.points.batch.create(collectionName: self.collectionName, query, request)
    }
}
