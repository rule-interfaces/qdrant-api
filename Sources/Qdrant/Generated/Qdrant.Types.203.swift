public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedPeerInfo: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var responsive: Bool
        public var details: Qdrant.DistributedPeerInfo.Details?

        public init(uri: String, responsive: Bool, details: Qdrant.DistributedPeerInfo.Details? = nil) {
            self.uri = uri
            self.responsive = responsive
            self.details = details
        }
    }
}

extension Qdrant.DistributedPeerInfo {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case distributedPeerDetails(Qdrant.DistributedPeerDetails)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["commit", "consensus_thread_status", "is_voter", "num_pending_operations", "term", "version"]) {
                        return .distributedPeerDetails(try Qdrant.DistributedPeerDetails.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .distributedPeerDetails(let value): try Qdrant.DistributedPeerDetails.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
