extension Qdrant.Path {
    public struct Livez: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> String { try await self.contract.livez.get() }
    }
}
