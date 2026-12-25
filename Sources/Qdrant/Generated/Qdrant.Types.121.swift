public import JSON
public import JSON_Macros

extension Qdrant {
    public enum ConsensusThreadStatus: Hashable, Sendable, JSON.Coded {
        indirect case object(Qdrant.ConsensusThreadStatus.Object)
        indirect case objectValue(Qdrant.ConsensusThreadStatus.ObjectValue)
        indirect case objectValueValue(Qdrant.ConsensusThreadStatus.ObjectValueValue)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["consensus_thread_status"] == .string("working") { return .object(try Qdrant.ConsensusThreadStatus.Object.coder.parse(json: json)) }
                    if json.isObject && json["consensus_thread_status"] == .string("stopped_with_err") {
                        return .objectValueValue(try Qdrant.ConsensusThreadStatus.ObjectValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["consensus_thread_status"] == .string("stopped") { return .objectValue(try Qdrant.ConsensusThreadStatus.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Qdrant.ConsensusThreadStatus.Object.coder.json(value)
                    case .objectValue(let value): try Qdrant.ConsensusThreadStatus.ObjectValue.coder.json(value)
                    case .objectValueValue(let value): try Qdrant.ConsensusThreadStatus.ObjectValueValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var consensusThreadStatus: String
        public var lastUpdate: String

        public init(consensusThreadStatus: String, lastUpdate: String) {
            self.consensusThreadStatus = consensusThreadStatus
            self.lastUpdate = lastUpdate
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var consensusThreadStatus: String

        public init(consensusThreadStatus: String) {
            self.consensusThreadStatus = consensusThreadStatus
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var consensusThreadStatus: String
        public var err: String

        public init(consensusThreadStatus: String, err: String) {
            self.consensusThreadStatus = consensusThreadStatus
            self.err = err
        }
    }
}
