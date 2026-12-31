public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Vectors {
    public struct Delete: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Vectors {
    public var delete: Qdrant.Path.Collection.Points.Vectors.Delete { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Vectors.Delete {
    public func create(
        vector: [String],
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Points.Vectors.Delete.Request.CreateQuery.Ordering? = nil,
        timeout: Int64? = nil,
        points: [Qdrant.ExtendedPointId]? = nil,
        filter: QdrantContracts.API.Collections.Points.Vectors.Delete.Request.Create.Filter? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Vectors.Delete.Request.Create.ShardKey? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Vectors.Delete.Reply.Create {
        try await self.contract.collections.points.vectors.delete.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Vectors.Delete.Request.CreateQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Points.Vectors.Delete.Request.Create(vector: vector, points: points, filter: filter, shardKey: shardKey)
        )
    }
}
