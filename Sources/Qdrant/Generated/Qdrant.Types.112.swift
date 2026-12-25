public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterTelemetry: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var status: Qdrant.ClusterTelemetry.Status?
        public var config: Qdrant.ClusterTelemetry.Config?
        public var peers: [String: Qdrant.PeerInfo]?
        public var peerMetadata: [String: Qdrant.PeerMetadata]?
        public var metadata: JSON?
        public var reshardingEnabled: Bool?

        public init(
            enabled: Bool,
            status: Qdrant.ClusterTelemetry.Status? = nil,
            config: Qdrant.ClusterTelemetry.Config? = nil,
            peers: [String: Qdrant.PeerInfo]? = nil,
            peerMetadata: [String: Qdrant.PeerMetadata]? = nil,
            metadata: JSON? = nil,
            reshardingEnabled: Bool? = nil
        ) {
            self.enabled = enabled
            self.status = status
            self.config = config
            self.peers = peers
            self.peerMetadata = peerMetadata
            self.metadata = metadata
            self.reshardingEnabled = reshardingEnabled
        }
    }
}

extension Qdrant.ClusterTelemetry {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case clusterStatusTelemetry(Qdrant.ClusterStatusTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["commit", "consensus_thread_status", "is_voter", "number_of_peers", "pending_operations", "term"]) {
                        return .clusterStatusTelemetry(try Qdrant.ClusterStatusTelemetry.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .clusterStatusTelemetry(let value): try Qdrant.ClusterStatusTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.ClusterTelemetry {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case clusterConfigTelemetry(Qdrant.ClusterConfigTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["consensus", "grpc_timeout_ms", "p2p"]) { return .clusterConfigTelemetry(try Qdrant.ClusterConfigTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .clusterConfigTelemetry(let value): try Qdrant.ClusterConfigTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
