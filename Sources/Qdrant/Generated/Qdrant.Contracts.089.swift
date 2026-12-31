public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Scroll: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var scroll: Qdrant.Path.Collection.Points.Scroll { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Scroll {
    public func create(
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Scroll.Request.Create.ShardKey? = nil,
        offset: QdrantContracts.API.Collections.Points.Scroll.Request.Create.Offset? = nil,
        limit: UInt? = nil,
        filter: QdrantContracts.API.Collections.Points.Scroll.Request.Create.Filter? = nil,
        withPayload: QdrantContracts.API.Collections.Points.Scroll.Request.Create.WithPayload? = nil,
        withVector: Qdrant.WithVector? = nil,
        orderBy: QdrantContracts.API.Collections.Points.Scroll.Request.Create.OrderBy? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Scroll.Reply.Create {
        try await self.contract.collections.points.scroll.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Scroll.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Scroll.Request.Create(
                shardKey: shardKey,
                offset: offset,
                limit: limit,
                filter: filter,
                withPayload: withPayload,
                withVector: withVector,
                orderBy: orderBy
            )
        )
    }
}
