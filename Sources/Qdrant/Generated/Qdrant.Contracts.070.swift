public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Shards: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var shards: Qdrant.Path.Collection.Shards { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Shards {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Get { try await self.contract.collections.shards.get(collectionName: self.collectionName) }

    public func replace(
        shardKey: Qdrant.ShardKey,
        timeout: Int64? = nil,
        shardsNumber: UInt32? = nil,
        replicationFactor: UInt32? = nil,
        placement: [UInt64]? = nil,
        initialState: QdrantContracts.API.Collections.Shards.Request.Replace.InitialState? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Replace {
        try await self.contract.collections.shards.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Shards.Request.ReplaceQuery(timeout: timeout),
            QdrantContracts.API.Collections.Shards.Request.Replace(
                shardKey: shardKey,
                shardsNumber: shardsNumber,
                replicationFactor: replicationFactor,
                placement: placement,
                initialState: initialState
            )
        )
    }
}
