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
        wait: Bool? = nil,
        enabled: Bool? = nil,
        maxResidentMemoryPercent: Int64? = nil,
        maxDiskUsagePercent: Int64? = nil,
        releaseMarginPercent: Int64? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Quotas.Reply.Replace {
        try await self.contract.quotas.replace(
            QdrantContracts.API.Quotas.Request.ReplaceQuery(wait: wait),
            QdrantContracts.API.Quotas.Request.Replace(
                enabled: enabled,
                maxResidentMemoryPercent: maxResidentMemoryPercent,
                maxDiskUsagePercent: maxDiskUsagePercent,
                releaseMarginPercent: releaseMarginPercent
            )
        )
    }
}
