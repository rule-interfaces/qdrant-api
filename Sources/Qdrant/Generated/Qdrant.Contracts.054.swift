public import Qdrant_Types

extension Qdrant.Path {
    public struct Metrics: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var metrics: Qdrant.Path.Metrics { .init(contract: contract) }
}

extension Qdrant.Path.Metrics {
    public func get(anonymize: Bool? = nil, perCollection: Bool? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> String {
        try await self.contract.metrics.get(QdrantContracts.API.Metrics.Request.GetQuery(anonymize: anonymize, perCollection: perCollection, timeout: timeout))
    }
}
