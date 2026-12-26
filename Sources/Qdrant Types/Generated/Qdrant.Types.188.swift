public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlags: Hashable, Sendable, JSON.Coded {
        public var all: Bool?
        public var incrementalHnswBuilding: Bool?
        public var appendableQuantization: Bool?
        public var singleFileMmapVectorStorage: Bool?
        public var asyncPayloadStorage: Bool?
        public var asyncHnswGraph: Bool?
        public var writeSegmentManifest: Bool?
        public var appendOnlyMutations: Bool?
        public var compactBitmask: Bool?
        public var appendOnlyStorages: Bool?
        public var compactLogstoreTracker: Bool?
        public var transferRawPoints: Bool?
        public var transferRawPayloads: Bool?
        public var combinedVectorStorage: Bool?
        public var versionedDeletes: Bool?
        public var pipnnGraphBuilding: Bool?
        public var serverlessCompatible: Bool?

        public init(
            all: Bool? = nil,
            incrementalHnswBuilding: Bool? = nil,
            appendableQuantization: Bool? = nil,
            singleFileMmapVectorStorage: Bool? = nil,
            asyncPayloadStorage: Bool? = nil,
            asyncHnswGraph: Bool? = nil,
            writeSegmentManifest: Bool? = nil,
            appendOnlyMutations: Bool? = nil,
            compactBitmask: Bool? = nil,
            appendOnlyStorages: Bool? = nil,
            compactLogstoreTracker: Bool? = nil,
            transferRawPoints: Bool? = nil,
            transferRawPayloads: Bool? = nil,
            combinedVectorStorage: Bool? = nil,
            versionedDeletes: Bool? = nil,
            pipnnGraphBuilding: Bool? = nil,
            serverlessCompatible: Bool? = nil
        ) {
            self.all = all
            self.incrementalHnswBuilding = incrementalHnswBuilding
            self.appendableQuantization = appendableQuantization
            self.singleFileMmapVectorStorage = singleFileMmapVectorStorage
            self.asyncPayloadStorage = asyncPayloadStorage
            self.asyncHnswGraph = asyncHnswGraph
            self.writeSegmentManifest = writeSegmentManifest
            self.appendOnlyMutations = appendOnlyMutations
            self.compactBitmask = compactBitmask
            self.appendOnlyStorages = appendOnlyStorages
            self.compactLogstoreTracker = compactLogstoreTracker
            self.transferRawPoints = transferRawPoints
            self.transferRawPayloads = transferRawPayloads
            self.combinedVectorStorage = combinedVectorStorage
            self.versionedDeletes = versionedDeletes
            self.pipnnGraphBuilding = pipnnGraphBuilding
            self.serverlessCompatible = serverlessCompatible
        }
    }
}
