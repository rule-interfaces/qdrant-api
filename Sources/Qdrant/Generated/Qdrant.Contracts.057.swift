public import Qdrant_Types

extension Qdrant.Path {
    public struct Readyz: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Readyz {
    public func get() async throws(Qdrant.Failure) -> String { try await self.contract.readyz.get() }
}
