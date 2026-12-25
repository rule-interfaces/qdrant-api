public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedClusterTelemetry: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var peers: [String: Qdrant.DistributedPeerInfo]
        public var numberOfPeers: Int64?

        public init(enabled: Bool, peers: [String: Qdrant.DistributedPeerInfo], numberOfPeers: Int64? = nil) {
            self.enabled = enabled
            self.peers = peers
            self.numberOfPeers = numberOfPeers
        }
    }
}
