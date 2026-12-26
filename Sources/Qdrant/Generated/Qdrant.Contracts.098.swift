public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Item: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let id: Qdrant.ExtendedPointIdForm
    }
}

extension Qdrant.Path.Collection.Points {
    public func callAsFunction(_ id: Qdrant.ExtendedPointIdForm) -> Qdrant.Path.Collection.Points.Item { .init(contract: contract, collectionName: collectionName, id: id) }
}

extension Qdrant.Path.Collection.Points.Item {
    public func get(consistency: Qdrant.ReadConsistencyForm? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Get {
        try await self.contract.collections.points.get(
            collectionName: self.collectionName,
            id: self.id,
            QdrantContracts.API.Collections.Points.Request.GetQuery(consistency: consistency, timeout: timeout)
        )
    }
}
