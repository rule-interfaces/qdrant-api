extension Qdrant.Path {
    public struct Quotas: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> Qdrant.API.Quotas.Reply.Get { try await self.contract.quotas.get() }
        public func replace(_ query: Qdrant.API.Quotas.Request.ReplaceQuery, _ request: Qdrant.API.Quotas.Request.Replace) async throws(Qdrant.Failure) -> Qdrant.API.Quotas.Reply.Replace {
            try await self.contract.quotas.replace(query, request)
        }
    }
}
