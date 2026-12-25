extension Qdrant.Path {
    public struct Healthz: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> String { try await self.contract.healthz.get() }
    }
}
