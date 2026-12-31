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
        operations: [Qdrant.UpdateOperation],
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Points.Batch.Request.CreateQuery.Ordering? = nil,
        timeout: Int64? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Batch.Reply.Create {
        try await self.contract.collections.points.batch.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Batch.Request.CreateQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Points.Batch.Request.Create(operations: operations)
        )
    }
}
