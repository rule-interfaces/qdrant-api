public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Field: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let fieldName: String
    }
}

extension Qdrant.Path.Collection.Field {
    public func delete(
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Index.Request.DeleteQuery.Ordering? = nil,
        timeout: Int64? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Index.Reply.Delete {
        try await self.contract.collections.index.delete(
            collectionName: self.collectionName,
            fieldName: self.fieldName,
            QdrantContracts.API.Collections.Index.Request.DeleteQuery(wait: wait, ordering: ordering, timeout: timeout)
        )
    }
}
