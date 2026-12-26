public import Qdrant_Types

extension Qdrant.Path {
    public struct Healthz: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var healthz: Qdrant.Path.Healthz { .init(contract: contract) }
}

extension Qdrant.Path.Healthz {
    public func get() async throws(Qdrant.Failure) -> String { try await self.contract.healthz.get() }
}
