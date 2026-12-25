public import JSON
public import JSON_Macros

extension Qdrant {
    public enum ClusterStatus: Hashable, Sendable, JSON.Coded {
        indirect case object(Qdrant.ClusterStatus.Object)
        indirect case objectValue(Qdrant.ClusterStatus.ObjectValue)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["status"] == .string("enabled") { return .objectValue(try Qdrant.ClusterStatus.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["status"] == .string("disabled") { return .object(try Qdrant.ClusterStatus.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Qdrant.ClusterStatus.Object.coder.json(value)
                    case .objectValue(let value): try Qdrant.ClusterStatus.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.ClusterStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension Qdrant.ClusterStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var peerId: Int64
        public var peers: [String: Qdrant.PeerInfo]
        public var raftInfo: Qdrant.RaftInfo
        public var consensusThreadStatus: Qdrant.ConsensusThreadStatus
        public var messageSendFailures: [String: Qdrant.MessageSendErrors]

        public init(
            status: String,
            peerId: Int64,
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
