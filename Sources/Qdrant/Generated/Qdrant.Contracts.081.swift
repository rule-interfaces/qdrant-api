public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Points: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var delete: Qdrant.Path.Collection.Points.Delete { .init(contract: contract, collectionName: collectionName) }

    public var vectors: Qdrant.Path.Collection.Points.Vectors { .init(contract: contract, collectionName: collectionName) }

    public var payload: Qdrant.Path.Collection.Points.Payload { .init(contract: contract, collectionName: collectionName) }

    public var batch: Qdrant.Path.Collection.Points.Batch { .init(contract: contract, collectionName: collectionName) }

    public var scroll: Qdrant.Path.Collection.Points.Scroll { .init(contract: contract, collectionName: collectionName) }

    public var count: Qdrant.Path.Collection.Points.Count { .init(contract: contract, collectionName: collectionName) }

    public var query: Qdrant.Path.Collection.Points.Query { .init(contract: contract, collectionName: collectionName) }

    public var search: Qdrant.Path.Collection.Points.Search { .init(contract: contract, collectionName: collectionName) }

    public func callAsFunction(_ id: String) -> Qdrant.Path.Collection.Points.Item { .init(contract: contract, collectionName: collectionName, id: id) }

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
