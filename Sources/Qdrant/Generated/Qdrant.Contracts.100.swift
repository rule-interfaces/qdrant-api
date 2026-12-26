public import Byte
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard {
    public struct Snapshot: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard {
    public var snapshot: Qdrant.Path.Collection.Shard.Snapshot { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
}

extension Qdrant.Path.Collection.Shard.Snapshot {
    public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.collections.shards.snapshot.get(collectionName: self.collectionName, shardId: self.shardId) }
}
