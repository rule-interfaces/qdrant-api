public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct Peer: Sendable {
        let contract: QdrantContracts.API
    }
}
