public import Qdrant_Types

extension Qdrant.Path {
    public struct Cluster: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster {
    public var telemetry: Qdrant.Path.Cluster.Telemetry { .init(contract: contract) }

    public var settings: Qdrant.Path.Cluster.Settings { .init(contract: contract) }

    public var recover: Qdrant.Path.Cluster.Recover { .init(contract: contract) }

    public var peer: Qdrant.Path.Cluster.Peer { .init(contract: contract) }

    public func peer(_ peerId: Int64) -> Qdrant.Path.Cluster.PeerStep { .init(contract: contract, peerId: peerId) }

    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Reply.Get { try await self.contract.cluster.get() }
}
