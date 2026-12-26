public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Index: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var index: Qdrant.Path.Collection.Index { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Index {
    public func replace(
        _ query: QdrantContracts.API.Collections.Index.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Index.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Index.Reply.Replace {
        try await self.contract.collections.index.replace(collectionName: self.collectionName, query, request)
    }
}
