public import Qdrant_Types

extension Qdrant.Path {
    public struct Telemetry: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var telemetry: Qdrant.Path.Telemetry { .init(contract: contract) }
}

extension Qdrant.Path.Telemetry {
    public func get(anonymize: Bool? = nil, detailsLevel: Int64? = nil, perCollection: Bool? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Telemetry.Reply.Get {
        try await self.contract.telemetry.get(QdrantContracts.API.Telemetry.Request.GetQuery(anonymize: anonymize, detailsLevel: detailsLevel, perCollection: perCollection, timeout: timeout))
    }
}
