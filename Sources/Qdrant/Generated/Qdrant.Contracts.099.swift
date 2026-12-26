public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Shard: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let shardId: Int64
    }
}

extension Qdrant.Path.Collection {
    public func shard(_ shardId: Int64) -> Qdrant.Path.Collection.Shard { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
}
