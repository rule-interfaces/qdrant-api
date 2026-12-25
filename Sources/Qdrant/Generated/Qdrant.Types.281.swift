public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialSnapshotTelemetry: Hashable, Sendable, JSON.Coded {
        public var ongoingCreateSnapshotRequests: Int64
        public var isRecovering: Bool
        public var recoveryTimestamp: Int64

        public init(ongoingCreateSnapshotRequests: Int64, isRecovering: Bool, recoveryTimestamp: Int64) {
            self.ongoingCreateSnapshotRequests = ongoingCreateSnapshotRequests
            self.isRecovering = isRecovering
            self.recoveryTimestamp = recoveryTimestamp
        }
    }
}
