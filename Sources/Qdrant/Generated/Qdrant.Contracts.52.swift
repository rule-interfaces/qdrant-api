extension Qdrant.Path {
    public struct Telemetry: Sendable {
        let contract: Qdrant.API
        public func get(anonymize: Bool? = nil, detailsLevel: Int64? = nil, perCollection: Bool? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Telemetry.Reply.Get {
            try await self.contract.telemetry.get(Qdrant.API.Telemetry.Request.GetQuery(anonymize: anonymize, detailsLevel: detailsLevel, perCollection: perCollection, timeout: timeout))
        }
    }
}
