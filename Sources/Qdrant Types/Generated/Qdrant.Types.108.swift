public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsTelemetry: Hashable, Sendable, JSON.Coded {
        public var numberOfCollections: UInt
        public var maxCollections: UInt?
        public var collections: [Qdrant.CollectionTelemetryEnum]?
        public var snapshots: [Qdrant.CollectionSnapshotTelemetry]?

        public init(numberOfCollections: UInt, maxCollections: UInt? = nil, collections: [Qdrant.CollectionTelemetryEnum]? = nil, snapshots: [Qdrant.CollectionSnapshotTelemetry]? = nil) {
            self.numberOfCollections = numberOfCollections
            self.maxCollections = maxCollections
            self.collections = collections
            self.snapshots = snapshots
        }
    }
}
