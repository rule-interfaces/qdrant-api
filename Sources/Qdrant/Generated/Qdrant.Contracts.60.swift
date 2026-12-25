extension Qdrant.Path {
    public struct Aliases: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> Qdrant.API.Aliases.Reply.Get { try await self.contract.aliases.get() }
    }
}
