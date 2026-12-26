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
        _ query: QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Reply.Create {
        try await self.contract.collections.points.search.matrix.pairs.create(collectionName: self.collectionName, query, request)
    }
}
