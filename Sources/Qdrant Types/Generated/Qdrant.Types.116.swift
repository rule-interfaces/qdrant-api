public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaftInfo: Hashable, Sendable, JSON.Coded {
        public var term: UInt64
        public var commit: UInt64
        public var pendingOperations: UInt
        public var isVoter: Bool
        public var leader: UInt64?
        public var role: Qdrant.RaftInfo.Role?

        public init(term: UInt64, commit: UInt64, pendingOperations: UInt, isVoter: Bool, leader: UInt64? = nil, role: Qdrant.RaftInfo.Role? = nil) {
            self.term = term
            self.commit = commit
            self.pendingOperations = pendingOperations
            self.isVoter = isVoter
            self.leader = leader
            self.role = role
        }
    }
}

extension Qdrant.RaftInfo.Role.Choice {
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

extension Qdrant.RaftInfo.Role {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("Follower"), .string("Candidate"), .string("Leader"), .string("PreCandidate")].contains(json) {
                    return .choice(try Qdrant.RaftInfo.Role.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.RaftInfo.Role.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.RaftInfo.Role {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case follower
        case candidate
        case leader
        case preCandidate
        case other(String)
    }
}

extension Qdrant.RaftInfo {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.RaftInfo.Role.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
