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
        fieldName: String,
        wait: Bool? = nil,
        ordering: QdrantContracts.API.Collections.Index.Request.ReplaceQuery.Ordering? = nil,
        timeout: Int64? = nil,
        fieldSchema: QdrantContracts.API.Collections.Index.Request.Replace.FieldSchema? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Index.Reply.Replace {
        try await self.contract.collections.index.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Index.Request.ReplaceQuery(wait: wait, ordering: ordering, timeout: timeout),
            QdrantContracts.API.Collections.Index.Request.Replace(fieldName: fieldName, fieldSchema: fieldSchema)
        )
    }
}
