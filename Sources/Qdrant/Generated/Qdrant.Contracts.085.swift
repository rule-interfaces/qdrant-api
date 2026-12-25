public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Payload: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Payload {
    public var delete: Qdrant.Path.Collection.Points.Payload.Delete { .init(contract: contract, collectionName: collectionName) }

    public var clear: Qdrant.Path.Collection.Points.Payload.Clear { .init(contract: contract, collectionName: collectionName) }

    public func create(
        _ query: QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Payload.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Reply.Create {
        try await self.contract.collections.points.payload.create(collectionName: self.collectionName, query, request)
    }

    public func replace(
        _ query: QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Points.Payload.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Reply.Replace {
        try await self.contract.collections.points.payload.replace(collectionName: self.collectionName, query, request)
    }
}
