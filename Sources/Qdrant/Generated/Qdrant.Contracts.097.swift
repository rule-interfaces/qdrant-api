public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Search.Matrix {
    public struct Offsets: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Search.Matrix {
    public var offsets: Qdrant.Path.Collection.Points.Search.Matrix.Offsets { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Search.Matrix.Offsets {
    public func create(
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.ShardKey? = nil,
        filter: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.Filter? = nil,
        sample: UInt? = nil,
        limit: UInt? = nil,
        using: String? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create {
        try await self.contract.collections.points.search.matrix.offsets.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create(shardKey: shardKey, filter: filter, sample: sample, limit: limit, using: using)
        )
    }
}
