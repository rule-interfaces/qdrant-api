public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Query: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Query {
    public var batch: Qdrant.Path.Collection.Points.Query.Batch { .init(contract: contract, collectionName: collectionName) }

    public var groups: Qdrant.Path.Collection.Points.Query.Groups { .init(contract: contract, collectionName: collectionName) }

    public func create(
        _ query: QdrantContracts.API.Collections.Points.Query.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Query.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Reply.Create {
        try await self.contract.collections.points.query.create(collectionName: self.collectionName, query, request)
    }
}
