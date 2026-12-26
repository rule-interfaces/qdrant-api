public import JSON
public import JSON_Macros

extension Qdrant {
    public enum ClusterStatus: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Qdrant.ClusterStatus.Disabled)
        indirect case enabled(Qdrant.ClusterStatus.Enabled)
        case other(JSON)
    }
}

extension Qdrant.ClusterStatus.Disabled.Status {
    public var description: String { rawValue }
}

extension Qdrant.ClusterStatus.Disabled {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Qdrant.ClusterStatus.Enabled.Status {
    public var description: String { rawValue }
}

extension Qdrant.ClusterStatus.Enabled {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Qdrant.ClusterStatus {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("enabled") { return .enabled(try Qdrant.ClusterStatus.Enabled.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("disabled") { return .disabled(try Qdrant.ClusterStatus.Disabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Qdrant.ClusterStatus.Disabled.coder.json(value)
                case .enabled(let value): try Qdrant.ClusterStatus.Enabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ClusterStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public let status: Qdrant.ClusterStatus.Disabled.Status

        public init() {
            self.status = .disabled
        }

        private init(status: Qdrant.ClusterStatus.Disabled.Status) {
            self.status = status
        }
    }
}

extension Qdrant.ClusterStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enabled: Hashable, Sendable, JSON.Coded {
        public let status: Qdrant.ClusterStatus.Enabled.Status
        public var peerId: UInt64
        public var peers: [String: Qdrant.PeerInfo]
        public var raftInfo: Qdrant.RaftInfo
        public var consensusThreadStatus: Qdrant.ConsensusThreadStatus
        public var messageSendFailures: [String: Qdrant.MessageSendErrors]

        public init(
            peerId: UInt64,
            peers: [String: Qdrant.PeerInfo],
            raftInfo: Qdrant.RaftInfo,
            consensusThreadStatus: Qdrant.ConsensusThreadStatus,
            messageSendFailures: [String: Qdrant.MessageSendErrors]
        ) {
            self.peerId = peerId
            self.peers = peers
            self.raftInfo = raftInfo
            self.consensusThreadStatus = consensusThreadStatus
            self.messageSendFailures = messageSendFailures
            self.status = .enabled
        }

        private init(
            status: Qdrant.ClusterStatus.Enabled.Status,
            peerId: UInt64,
            peers: [String: Qdrant.PeerInfo],
            raftInfo: Qdrant.RaftInfo,
            consensusThreadStatus: Qdrant.ConsensusThreadStatus,
            messageSendFailures: [String: Qdrant.MessageSendErrors]
        ) {
            self.status = status
            self.peerId = peerId
            self.peers = peers
            self.raftInfo = raftInfo
            self.consensusThreadStatus = consensusThreadStatus
            self.messageSendFailures = messageSendFailures
        }
    }
}
