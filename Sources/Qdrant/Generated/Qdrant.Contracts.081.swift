public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Points: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var points: Qdrant.Path.Collection.Points { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Create {
        try await self.contract.collections.points.create(collectionName: self.collectionName, query, request)
    }

    public func replace(
        _ query: QdrantContracts.API.Collections.Points.Request.ReplaceQuery,
        _ request: Qdrant.PointInsertOperations
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Replace {
        try await self.contract.collections.points.replace(collectionName: self.collectionName, query, request)
    }
}
