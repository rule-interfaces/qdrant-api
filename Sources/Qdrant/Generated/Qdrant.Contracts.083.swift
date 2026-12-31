public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Vectors: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var vectors: Qdrant.Path.Collection.Points.Vectors { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Vectors {
    public func replace(
        points: [Qdrant.PointVectors],
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Points.Vectors.Request.ReplaceQuery.Ordering? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Vectors.Request.Replace.ShardKey? = nil,
        updateFilter: QdrantContracts.API.Collections.Points.Vectors.Request.Replace.UpdateFilter? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Vectors.Reply.Replace {
        try await self.contract.collections.points.vectors.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Vectors.Request.ReplaceQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Points.Vectors.Request.Replace(points: points, shardKey: shardKey, updateFilter: updateFilter)
        )
    }
}
