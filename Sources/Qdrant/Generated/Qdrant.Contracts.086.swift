public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Payload {
    public struct Delete: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Payload {
    public var delete: Qdrant.Path.Collection.Points.Payload.Delete { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Payload.Delete {
    public func create(
        keys: [String],
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Points.Payload.Delete.Request.CreateQuery.Ordering? = nil,
        timeout: Int64? = nil,
        points: [Qdrant.ExtendedPointId]? = nil,
        filter: QdrantContracts.API.Collections.Points.Payload.Delete.Request.Create.Filter? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Payload.Delete.Request.Create.ShardKey? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Delete.Reply.Create {
        try await self.contract.collections.points.payload.delete.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Payload.Delete.Request.CreateQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Points.Payload.Delete.Request.Create(keys: keys, points: points, filter: filter, shardKey: shardKey)
        )
    }
}
