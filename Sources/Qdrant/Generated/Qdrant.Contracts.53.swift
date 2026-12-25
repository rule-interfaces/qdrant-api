extension Qdrant.Path {
    public struct Metrics: Sendable {
        let contract: Qdrant.API
        public func get(anonymize: Bool? = nil, perCollection: Bool? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> String {
            try await self.contract.metrics.get(Qdrant.API.Metrics.Request.GetQuery(anonymize: anonymize, perCollection: perCollection, timeout: timeout))
        }
    }
}
