public import Qdrant_Types

extension Qdrant.Path {
    public struct Aliases: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var aliases: Qdrant.Path.Aliases { .init(contract: contract) }
}

extension Qdrant.Path.Aliases {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Aliases.Reply.Get { try await self.contract.aliases.get() }
}
