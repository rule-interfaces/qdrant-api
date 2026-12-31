public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Query {
    public struct Batch: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Query {
    public var batch: Qdrant.Path.Collection.Points.Query.Batch { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Query.Batch {
    public func create(
        searches: [Qdrant.QueryRequest],
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        onError: QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create {
        try await self.contract.collections.points.query.batch.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Query.Batch.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Query.Batch.Request.Create(searches: searches, onError: onError)
        )
    }
}
