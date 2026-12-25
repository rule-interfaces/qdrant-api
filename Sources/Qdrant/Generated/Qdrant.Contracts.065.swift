public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct PeerStep: Sendable {
        let contract: QdrantContracts.API
        let peerId: Int64
    }
}

extension Qdrant.Path.Cluster.PeerStep {
    public func delete(timeout: Int64? = nil, force: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Peer.Reply.Delete {
        try await self.contract.cluster.peer.delete(peerId: self.peerId, QdrantContracts.API.Cluster.Peer.Request.DeleteQuery(timeout: timeout, force: force))
    }
}
