public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Search.Matrix {
    public struct Pairs: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Search.Matrix {
    public var pairs: Qdrant.Path.Collection.Points.Search.Matrix.Pairs { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Search.Matrix.Pairs {
    public func create(
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Request.Create.ShardKey? = nil,
        filter: QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Request.Create.Filter? = nil,
        sample: UInt? = nil,
        limit: UInt? = nil,
        using: String? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Reply.Create {
        try await self.contract.collections.points.search.matrix.pairs.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Request.Create(shardKey: shardKey, filter: filter, sample: sample, limit: limit, using: using)
        )
    }
}
