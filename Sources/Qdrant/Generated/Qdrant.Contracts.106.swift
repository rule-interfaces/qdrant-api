public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Vector: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let vectorName: String
    }
}

extension Qdrant.Path.Collection {
    public func vector(_ vectorName: String) -> Qdrant.Path.Collection.Vector { .init(contract: contract, collectionName: collectionName, vectorName: vectorName) }
}

extension Qdrant.Path.Collection.Vector {
    public func replace(
        _ query: QdrantContracts.API.Collections.Vectors.Request.ReplaceQuery,
        _ request: Qdrant.VectorNameConfig
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Vectors.Reply.Replace {
        try await self.contract.collections.vectors.replace(collectionName: self.collectionName, vectorName: self.vectorName, query, request)
    }

    public func delete(
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Vectors.Request.DeleteQuery.Ordering? = nil,
        timeout: Int64? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Vectors.Reply.Delete {
        try await self.contract.collections.vectors.delete(
            collectionName: self.collectionName,
            vectorName: self.vectorName,
            QdrantContracts.API.Collections.Vectors.Request.DeleteQuery(wait: wait, ordering: ordering, timeout: timeout)
        )
    }
}
