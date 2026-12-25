public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct Recover: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster.Recover {
    public func create() async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Recover.Reply.Create { try await self.contract.cluster.recover.create() }
}
