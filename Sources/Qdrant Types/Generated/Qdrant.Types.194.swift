public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionSnapshotTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var runningSnapshots: UInt?
        public var runningSnapshotRecovery: UInt?
        public var totalSnapshotCreations: UInt?

        public init(id: String, runningSnapshots: UInt? = nil, runningSnapshotRecovery: UInt? = nil, totalSnapshotCreations: UInt? = nil) {
            self.id = id
            self.runningSnapshots = runningSnapshots
            self.runningSnapshotRecovery = runningSnapshotRecovery
            self.totalSnapshotCreations = totalSnapshotCreations
        }
    }
}
