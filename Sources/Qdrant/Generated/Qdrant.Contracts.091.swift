public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Query: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var query: Qdrant.Path.Collection.Points.Query { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Query {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Query.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Query.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Reply.Create {
        try await self.contract.collections.points.query.create(collectionName: self.collectionName, query, request)
    }
}
