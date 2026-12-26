public import Qdrant_Types

extension Qdrant.Path {
    public struct Quotas: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var quotas: Qdrant.Path.Quotas { .init(contract: contract) }
}

extension Qdrant.Path.Quotas {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Quotas.Reply.Get { try await self.contract.quotas.get() }

    public func replace(
        _ query: QdrantContracts.API.Quotas.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Quotas.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Quotas.Reply.Replace {
        try await self.contract.quotas.replace(query, request)
    }
}
