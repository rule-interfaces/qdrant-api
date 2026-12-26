public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct Peer: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster {
    public var peer: Qdrant.Path.Cluster.Peer { .init(contract: contract) }
}
