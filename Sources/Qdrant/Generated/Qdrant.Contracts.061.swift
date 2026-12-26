public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct Settings: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster {
    public var settings: Qdrant.Path.Cluster.Settings { .init(contract: contract) }
}
