public import JSON
public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Payload: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var payload: Qdrant.Path.Collection.Points.Payload { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Payload {
    public func create(
        payload: JSON,
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery.Ordering? = nil,
        timeout: Int64? = nil,
        points: [Qdrant.ExtendedPointId]? = nil,
        filter: QdrantContracts.API.Collections.Points.Payload.Request.Create.Filter? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Payload.Request.Create.ShardKey? = nil,
        key: String? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Reply.Create {
        try await self.contract.collections.points.payload.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Points.Payload.Request.Create(payload: payload, points: points, filter: filter, shardKey: shardKey, key: key)
        )
    }

    public func replace(
        payload: JSON,
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery.Ordering? = nil,
        timeout: Int64? = nil,
        points: [Qdrant.ExtendedPointId]? = nil,
        filter: QdrantContracts.API.Collections.Points.Payload.Request.Replace.Filter? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Payload.Request.Replace.ShardKey? = nil,
        key: String? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Reply.Replace {
        try await self.contract.collections.points.payload.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Points.Payload.Request.Replace(payload: payload, points: points, filter: filter, shardKey: shardKey, key: key)
        )
    }
}
