public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotDescription: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var size: UInt64
        public var creationTime: String?
        public var checksum: String?

        public init(name: String, size: UInt64, creationTime: String? = nil, checksum: String? = nil) {
            self.name = name
            self.size = size
            self.creationTime = creationTime
            self.checksum = checksum
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardKeysResponse: Hashable, Sendable, JSON.Coded {
        public var shardKeys: [Qdrant.ShardKeyDescription]?

        public init(shardKeys: [Qdrant.ShardKeyDescription]? = nil) {
            self.shardKeys = shardKeys
        }
    }
}
