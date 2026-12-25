extension Qdrant.Path {
    public struct Snapshots: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> Qdrant.API.Snapshots.Reply.Get { try await self.contract.snapshots.get() }
        public func create(wait: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Snapshots.Reply.Create {
            try await self.contract.snapshots.create(Qdrant.API.Snapshots.Request.CreateQuery(wait: wait))
        }
    }
}
