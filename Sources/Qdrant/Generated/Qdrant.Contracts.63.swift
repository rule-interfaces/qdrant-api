public import Byte

extension Qdrant.Path {
    public struct Snapshot: Sendable {
        let contract: Qdrant.API
        let snapshotName: String
        public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.snapshots.get(snapshotName: self.snapshotName) }
        public func delete(wait: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Snapshots.Reply.Delete {
            try await self.contract.snapshots.delete(snapshotName: self.snapshotName, Qdrant.API.Snapshots.Request.DeleteQuery(wait: wait))
        }
    }
}
