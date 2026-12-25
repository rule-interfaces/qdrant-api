public import Qdrant_Types

extension Qdrant.Path.Cluster {
    public struct Telemetry: Sendable {
        let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster.Telemetry {
    public func get(detailsLevel: Int64? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Telemetry.Reply.Get {
        try await self.contract.cluster.telemetry.get(QdrantContracts.API.Cluster.Telemetry.Request.GetQuery(detailsLevel: detailsLevel, timeout: timeout))
    }
}
