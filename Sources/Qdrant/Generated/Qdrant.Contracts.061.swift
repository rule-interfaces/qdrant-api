public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct Settings: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster.Settings {
    public var sharedIndexing: Qdrant.Path.Cluster.Settings.SharedIndexing { .init(contract: contract) }
}
