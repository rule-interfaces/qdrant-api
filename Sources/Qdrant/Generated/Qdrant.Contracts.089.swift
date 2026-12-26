public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Scroll: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var scroll: Qdrant.Path.Collection.Points.Scroll { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Scroll {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Scroll.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Scroll.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Scroll.Reply.Create {
        try await self.contract.collections.points.scroll.create(collectionName: self.collectionName, query, request)
    }
}
