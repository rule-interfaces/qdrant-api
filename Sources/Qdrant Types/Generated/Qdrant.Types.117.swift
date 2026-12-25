public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Qdrant {
    public enum ConsensusThreadStatus: Hashable, Sendable, JSON.Coded {
        indirect case object(Qdrant.ConsensusThreadStatus.Object)
        indirect case objectValue(Qdrant.ConsensusThreadStatus.ObjectValue)
        indirect case objectValueValue(Qdrant.ConsensusThreadStatus.ObjectValueValue)
        case other(JSON)
    }
}

extension Qdrant.ConsensusThreadStatus.Object.ConsensusThreadStatus {
    public var description: String { rawValue }
}

extension Qdrant.ConsensusThreadStatus.Object {
    public enum ConsensusThreadStatus: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case working
    }
}

extension Qdrant.ConsensusThreadStatus.ObjectValue.ConsensusThreadStatus {
    public var description: String { rawValue }
}

extension Qdrant.ConsensusThreadStatus.ObjectValue {
    public enum ConsensusThreadStatus: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopped
    }
}

extension Qdrant.ConsensusThreadStatus.ObjectValueValue.ConsensusThreadStatus {
    public var description: String { rawValue }
}

extension Qdrant.ConsensusThreadStatus.ObjectValueValue {
    public enum ConsensusThreadStatus: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stoppedWithErr = "stopped_with_err"
    }
}

extension Qdrant.ConsensusThreadStatus {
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

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let consensusThreadStatus: Qdrant.ConsensusThreadStatus.Object.ConsensusThreadStatus
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.lastUpdate = lastUpdate
            self.consensusThreadStatus = .working
        }

        private init(consensusThreadStatus: Qdrant.ConsensusThreadStatus.Object.ConsensusThreadStatus, lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.consensusThreadStatus = consensusThreadStatus
            self.lastUpdate = lastUpdate
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let consensusThreadStatus: Qdrant.ConsensusThreadStatus.ObjectValue.ConsensusThreadStatus

        public init() {
            self.consensusThreadStatus = .stopped
        }

        private init(consensusThreadStatus: Qdrant.ConsensusThreadStatus.ObjectValue.ConsensusThreadStatus) {
            self.consensusThreadStatus = consensusThreadStatus
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public let consensusThreadStatus: Qdrant.ConsensusThreadStatus.ObjectValueValue.ConsensusThreadStatus
        public var err: String

        public init(err: String) {
            self.err = err
            self.consensusThreadStatus = .stoppedWithErr
        }

        private init(consensusThreadStatus: Qdrant.ConsensusThreadStatus.ObjectValueValue.ConsensusThreadStatus, err: String) {
            self.consensusThreadStatus = consensusThreadStatus
            self.err = err
        }
    }
}
