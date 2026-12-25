public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionSnapshotTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var runningSnapshots: Int64?
        public var runningSnapshotRecovery: Int64?
        public var totalSnapshotCreations: Int64?

        public init(id: String, runningSnapshots: Int64? = nil, runningSnapshotRecovery: Int64? = nil, totalSnapshotCreations: Int64? = nil) {
            self.id = id
            self.runningSnapshots = runningSnapshots
            self.runningSnapshotRecovery = runningSnapshotRecovery
            self.totalSnapshotCreations = totalSnapshotCreations
        }
    }
}
