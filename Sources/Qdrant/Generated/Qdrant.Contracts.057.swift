public import Qdrant_Types

extension Qdrant.Path {
    public struct Readyz: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var readyz: Qdrant.Path.Readyz { .init(contract: contract) }
}

extension Qdrant.Path.Readyz {
    public func get() async throws(Qdrant.Failure) -> String { try await self.contract.readyz.get() }
}
