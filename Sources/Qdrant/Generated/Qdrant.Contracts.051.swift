public import Qdrant_Types

extension Qdrant.Path {
    public struct Collections: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var collections: Qdrant.Path.Collections { .init(contract: contract) }
}

extension Qdrant.Path.Collections {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Get { try await self.contract.collections.get() }
}
