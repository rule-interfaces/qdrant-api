public import Qdrant_Types

extension Qdrant.Path {
    public struct Collection: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var shards: Qdrant.Path.Collection.Shards { .init(contract: contract, collectionName: collectionName) }

    public var aliases: Qdrant.Path.Collection.Aliases { .init(contract: contract, collectionName: collectionName) }

    public var index: Qdrant.Path.Collection.Index { .init(contract: contract, collectionName: collectionName) }

    public var exists: Qdrant.Path.Collection.Exists { .init(contract: contract, collectionName: collectionName) }

    public var vectors: Qdrant.Path.Collection.Vectors { .init(contract: contract, collectionName: collectionName) }

    public var cluster: Qdrant.Path.Collection.Cluster { .init(contract: contract, collectionName: collectionName) }

    public var optimizations: Qdrant.Path.Collection.Optimizations { .init(contract: contract, collectionName: collectionName) }

    public var snapshots: Qdrant.Path.Collection.Snapshots { .init(contract: contract, collectionName: collectionName) }

    public var points: Qdrant.Path.Collection.Points { .init(contract: contract, collectionName: collectionName) }

    public func shard(_ shardId: Int64) -> Qdrant.Path.Collection.Shard { .init(contract: contract, collectionName: collectionName, shardId: shardId) }

    public func field(_ fieldName: String) -> Qdrant.Path.Collection.Field { .init(contract: contract, collectionName: collectionName, fieldName: fieldName) }

    public func vector(_ vectorName: String) -> Qdrant.Path.Collection.Vector { .init(contract: contract, collectionName: collectionName, vectorName: vectorName) }

    public func snapshot(_ snapshotName: String) -> Qdrant.Path.Collection.Snapshot { .init(contract: contract, collectionName: collectionName, snapshotName: snapshotName) }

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
