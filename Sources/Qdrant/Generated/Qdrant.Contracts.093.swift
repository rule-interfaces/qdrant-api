public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Query {
    public struct Groups: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Query {
    public var groups: Qdrant.Path.Collection.Points.Query.Groups { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Query.Groups {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Query.Groups.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Groups.Reply.Create {
        try await self.contract.collections.points.query.groups.create(collectionName: self.collectionName, query, request)
    }
}
