public import JSON

extension Qdrant.Path {
    public struct Issues: Sendable {
        let contract: Qdrant.API
        public func get() async throws(Qdrant.Failure) -> JSON { try await self.contract.issues.get() }
        public func delete() async throws(Qdrant.Failure) -> Qdrant.API.Issues.Reply.Delete { try await self.contract.issues.delete() }
    }
}
