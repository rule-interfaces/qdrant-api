public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct PeerStep: Sendable {
        package let contract: QdrantContracts.API
        package let peerId: Int64
    }
}

extension Qdrant.Path.Cluster {
    public func peer(_ peerId: Int64) -> Qdrant.Path.Cluster.PeerStep { .init(contract: contract, peerId: peerId) }
}

extension Qdrant.Path.Cluster.PeerStep {
    public func delete(timeout: Int64? = nil, force: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Peer.Reply.Delete {
        try await self.contract.cluster.peer.delete(peerId: self.peerId, QdrantContracts.API.Cluster.Peer.Request.DeleteQuery(timeout: timeout, force: force))
    }
}
