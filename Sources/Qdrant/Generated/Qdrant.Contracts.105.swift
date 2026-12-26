public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Field: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let fieldName: String
    }
}

extension Qdrant.Path.Collection {
    public func field(_ fieldName: String) -> Qdrant.Path.Collection.Field { .init(contract: contract, collectionName: collectionName, fieldName: fieldName) }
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
