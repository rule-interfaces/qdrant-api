public import Byte
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard {
    public struct Snapshot: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard.Snapshot {
    public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.collections.shards.snapshot.get(collectionName: self.collectionName, shardId: self.shardId) }
}
