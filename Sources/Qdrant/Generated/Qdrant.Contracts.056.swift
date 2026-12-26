public import Qdrant_Types

extension Qdrant.Path {
    public struct Livez: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var livez: Qdrant.Path.Livez { .init(contract: contract) }
}

extension Qdrant.Path.Livez {
    public func get() async throws(Qdrant.Failure) -> String { try await self.contract.livez.get() }
}
