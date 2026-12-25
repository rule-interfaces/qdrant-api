public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedClusterTelemetry: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var peers: [String: Qdrant.DistributedPeerInfo]
        public var numberOfPeers: UInt64?

        public init(enabled: Bool, peers: [String: Qdrant.DistributedPeerInfo], numberOfPeers: UInt64? = nil) {
            self.enabled = enabled
            self.peers = peers
            self.numberOfPeers = numberOfPeers
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PeerInfo: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}
