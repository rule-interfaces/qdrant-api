public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Vectors: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var vectors: Qdrant.Path.Collection.Points.Vectors { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Vectors {
    public func replace(
        _ query: QdrantContracts.API.Collections.Points.Vectors.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Points.Vectors.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Vectors.Reply.Replace {
        try await self.contract.collections.points.vectors.replace(collectionName: self.collectionName, query, request)
    }
}
