public import Qdrant_Types

extension Qdrant.Path {
    public struct Collection: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path {
    public func collection(_ collectionName: String) -> Qdrant.Path.Collection { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.GetCollectionName { try await self.contract.collections.get(collectionName: self.collectionName) }

    public func replace(
        _ query: QdrantContracts.API.Collections.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Replace {
        try await self.contract.collections.replace(collectionName: self.collectionName, query, request)
    }

    public func update(
        _ query: QdrantContracts.API.Collections.Request.UpdateQuery,
        _ request: QdrantContracts.API.Collections.Request.Update
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Update {
        try await self.contract.collections.update(collectionName: self.collectionName, query, request)
    }

    public func delete(timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Delete {
        try await self.contract.collections.delete(collectionName: self.collectionName, QdrantContracts.API.Collections.Request.DeleteQuery(timeout: timeout))
    }

    public func facet(
        _ query: QdrantContracts.API.Collections.Request.FacetQuery,
        _ request: QdrantContracts.API.Collections.Request.Facet
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Facet {
        try await self.contract.collections.facet(collectionName: self.collectionName, query, request)
    }
}
