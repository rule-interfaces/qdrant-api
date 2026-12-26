public import Qdrant_Types

extension Qdrant {
    public struct Path: Sendable {
        package let contract: QdrantContracts.API

        public init(_ api: QdrantContracts.API) { contract = api }
    }
}

extension Qdrant.Path {
    public func get() async throws(Qdrant.Failure) -> Qdrant.VersionInfo { try await self.contract.get() }
}
