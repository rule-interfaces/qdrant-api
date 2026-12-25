public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotaStatus: Hashable, Sendable, JSON.Coded {
        public var config: Qdrant.QuotaConfig
        public var usage: Qdrant.QuotaUsage
        public var peers: [String: Qdrant.PeerQuotaUsage]?

        public init(config: Qdrant.QuotaConfig, usage: Qdrant.QuotaUsage, peers: [String: Qdrant.PeerQuotaUsage]? = nil) {
            self.config = config
            self.usage = usage
            self.peers = peers
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionInfo: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var version: String
        public var commit: String?

        public init(title: String, version: String, commit: String? = nil) {
            self.title = title
            self.version = version
            self.commit = commit
        }
    }
}
