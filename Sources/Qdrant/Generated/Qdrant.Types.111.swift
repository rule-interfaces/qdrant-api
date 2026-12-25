public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsTelemetry: Hashable, Sendable, JSON.Coded {
        public var numberOfCollections: Int64
        public var maxCollections: Int64?
        public var collections: [Qdrant.CollectionTelemetryEnum]?
        public var snapshots: [Qdrant.CollectionSnapshotTelemetry]?

        public init(numberOfCollections: Int64, maxCollections: Int64? = nil, collections: [Qdrant.CollectionTelemetryEnum]? = nil, snapshots: [Qdrant.CollectionSnapshotTelemetry]? = nil) {
            self.numberOfCollections = numberOfCollections
            self.maxCollections = maxCollections
            self.collections = collections
            self.snapshots = snapshots
        }
    }
}
