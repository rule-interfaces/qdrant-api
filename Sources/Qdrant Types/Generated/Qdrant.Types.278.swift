public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialSnapshotTelemetry: Hashable, Sendable, JSON.Coded {
        public var ongoingCreateSnapshotRequests: UInt
        public var isRecovering: Bool
        public var recoveryTimestamp: UInt64

        public init(ongoingCreateSnapshotRequests: UInt, isRecovering: Bool, recoveryTimestamp: UInt64) {
            self.ongoingCreateSnapshotRequests = ongoingCreateSnapshotRequests
            self.isRecovering = isRecovering
            self.recoveryTimestamp = recoveryTimestamp
        }
    }
}
