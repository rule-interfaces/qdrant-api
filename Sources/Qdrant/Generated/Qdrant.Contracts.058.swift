public import JSON
public import Qdrant_Types

extension Qdrant.Path {
    public struct Issues: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var issues: Qdrant.Path.Issues { .init(contract: contract) }
}

extension Qdrant.Path.Issues {
    public func get() async throws(Qdrant.Failure) -> JSON { try await self.contract.issues.get() }

    public func delete() async throws(Qdrant.Failure) -> QdrantContracts.API.Issues.Reply.Delete { try await self.contract.issues.delete() }
}
