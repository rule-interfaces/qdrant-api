public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Count: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var count: Qdrant.Path.Collection.Points.Count { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Count {
    public func create(
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Count.Request.Create.ShardKey? = nil,
        filter: QdrantContracts.API.Collections.Points.Count.Request.Create.Filter? = nil,
        exact: Bool? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Count.Reply.Create {
        try await self.contract.collections.points.count.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Count.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Count.Request.Create(shardKey: shardKey, filter: filter, exact: exact)
        )
    }
}
