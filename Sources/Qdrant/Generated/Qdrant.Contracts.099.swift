public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Shard: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard {
    public var snapshot: Qdrant.Path.Collection.Shard.Snapshot { .init(contract: contract, collectionName: collectionName, shardId: shardId) }

    public var snapshots: Qdrant.Path.Collection.Shard.Snapshots { .init(contract: contract, collectionName: collectionName, shardId: shardId) }

    public func snapshot(_ snapshotName: String) -> Qdrant.Path.Collection.Shard.SnapshotStep {
        .init(contract: contract, collectionName: collectionName, shardId: shardId, snapshotName: snapshotName)
    }
}
