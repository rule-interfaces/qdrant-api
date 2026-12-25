extension Qdrant.Path {
    public struct Collections: Sendable {
        let contract: Qdrant.API
        public var aliases: Qdrant.Path.Collections.Aliases { .init(contract: contract) }
        public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Get { try await self.contract.collections.get() }

        public struct Aliases: Sendable {
            let contract: Qdrant.API
            public func create(
                _ query: Qdrant.API.Collections.Aliases.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Aliases.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Aliases.Reply.Create { try await self.contract.collections.aliases.create(query, request) }
        }
    }
}
