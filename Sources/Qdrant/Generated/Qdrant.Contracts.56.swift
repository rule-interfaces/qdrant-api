extension Qdrant.Path {
    public struct Readyz: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> String { try await self.contract.readyz.get() }
    }
}
