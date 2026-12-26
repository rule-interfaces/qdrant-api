public import Qdrant_Types

extension Qdrant.Path {
    public struct Cluster: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var cluster: Qdrant.Path.Cluster { .init(contract: contract) }
}

extension Qdrant.Path.Cluster {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Reply.Get { try await self.contract.cluster.get() }
}
