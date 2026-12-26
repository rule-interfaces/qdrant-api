public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedPeerDetails: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var isVoter: Bool
        public var term: UInt64
        public var commit: UInt64
        public var numPendingOperations: UInt64
        public var consensusThreadStatus: Qdrant.ConsensusThreadStatus
        public var role: Qdrant.DistributedPeerDetails.Role?

        public init(
            version: String,
            isVoter: Bool,
            term: UInt64,
            commit: UInt64,
            numPendingOperations: UInt64,
            consensusThreadStatus: Qdrant.ConsensusThreadStatus,
            role: Qdrant.DistributedPeerDetails.Role? = nil
        ) {
            self.version = version
            self.isVoter = isVoter
            self.term = term
            self.commit = commit
            self.numPendingOperations = numPendingOperations
            self.consensusThreadStatus = consensusThreadStatus
            self.role = role
        }
    }
}

extension Qdrant.DistributedPeerDetails.Role.Choice {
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

extension Qdrant.DistributedPeerDetails.Role {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("Follower"), .string("Candidate"), .string("Leader"), .string("PreCandidate")].contains(json) {
                    return .choice(try Qdrant.DistributedPeerDetails.Role.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.DistributedPeerDetails.Role.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DistributedPeerDetails.Role {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follower
        case candidate
        case leader
        case preCandidate
        case other(String)
    }
}

extension Qdrant.DistributedPeerDetails {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.DistributedPeerDetails.Role.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
