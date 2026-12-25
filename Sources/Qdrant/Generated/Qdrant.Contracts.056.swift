public import Qdrant_Types

extension Qdrant.Path {
    public struct Livez: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Livez {
    public func get() async throws(Qdrant.Failure) -> String { try await self.contract.livez.get() }
}
