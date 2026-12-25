public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatusTelemetry: Hashable, Sendable, JSON.Coded {
        public var numberOfPeers: UInt
        public var term: UInt64
        public var commit: UInt64
        public var pendingOperations: UInt
        public var isVoter: Bool
        public var consensusThreadStatus: Qdrant.ConsensusThreadStatus
        public var role: Qdrant.ClusterStatusTelemetry.Role?
        public var peerId: UInt64?

        public init(
            numberOfPeers: UInt,
            term: UInt64,
            commit: UInt64,
            pendingOperations: UInt,
            isVoter: Bool,
            consensusThreadStatus: Qdrant.ConsensusThreadStatus,
            role: Qdrant.ClusterStatusTelemetry.Role? = nil,
            peerId: UInt64? = nil
        ) {
            self.numberOfPeers = numberOfPeers
            self.term = term
            self.commit = commit
            self.pendingOperations = pendingOperations
            self.isVoter = isVoter
            self.consensusThreadStatus = consensusThreadStatus
            self.role = role
            self.peerId = peerId
        }
    }
}

extension Qdrant.ClusterStatusTelemetry.Role.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Follower": .follower
            case "Candidate": .candidate
            case "Leader": .leader
            case "PreCandidate": .preCandidate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .follower: "Follower"
        case .candidate: "Candidate"
        case .leader: "Leader"
        case .preCandidate: "PreCandidate"
        case .other(let value): value
        }
    }
}

extension Qdrant.ClusterStatusTelemetry.Role {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("Follower"), .string("Candidate"), .string("Leader"), .string("PreCandidate")].contains(json) {
                    return .choice(try Qdrant.ClusterStatusTelemetry.Role.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.ClusterStatusTelemetry.Role.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ClusterStatusTelemetry.Role {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follower
        case candidate
        case leader
        case preCandidate
        case other(String)
    }
}

extension Qdrant.ClusterStatusTelemetry {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ClusterStatusTelemetry.Role.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
