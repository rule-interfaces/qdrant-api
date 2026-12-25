public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Item: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let id: String
    }
}

extension Qdrant.Path.Collection.Points.Item {
    public func get(
        consistency: QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency? = nil,
        timeout: Int64? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Get {
        try await self.contract.collections.points.get(
            collectionName: self.collectionName,
            id: self.id,
            QdrantContracts.API.Collections.Points.Request.GetQuery(consistency: consistency, timeout: timeout)
        )
    }
}
