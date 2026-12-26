public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Qdrant {
    public enum ConsensusThreadStatus: Hashable, Sendable, JSON.Coded {
        indirect case working(Qdrant.ConsensusThreadStatus.Working)
        indirect case stopped(Qdrant.ConsensusThreadStatus.Stopped)
        indirect case stoppedWithErr(Qdrant.ConsensusThreadStatus.StoppedWithErr)
        case other(JSON)
    }
}

extension Qdrant.ConsensusThreadStatus.Working.ConsensusThreadStatus {
    public var description: String { rawValue }
}

extension Qdrant.ConsensusThreadStatus.Working {
    public enum ConsensusThreadStatus: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case working
    }
}

extension Qdrant.ConsensusThreadStatus.Stopped.ConsensusThreadStatus {
    public var description: String { rawValue }
}

extension Qdrant.ConsensusThreadStatus.Stopped {
    public enum ConsensusThreadStatus: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopped
    }
}

extension Qdrant.ConsensusThreadStatus.StoppedWithErr.ConsensusThreadStatus {
    public var description: String { rawValue }
}

extension Qdrant.ConsensusThreadStatus.StoppedWithErr {
    public enum ConsensusThreadStatus: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stoppedWithErr = "stopped_with_err"
    }
}

extension Qdrant.ConsensusThreadStatus {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["consensus_thread_status"] == .string("working") { return .working(try Qdrant.ConsensusThreadStatus.Working.coder.parse(json: json)) }
                if json.isObject && json["consensus_thread_status"] == .string("stopped_with_err") { return .stoppedWithErr(try Qdrant.ConsensusThreadStatus.StoppedWithErr.coder.parse(json: json)) }
                if json.isObject && json["consensus_thread_status"] == .string("stopped") { return .stopped(try Qdrant.ConsensusThreadStatus.Stopped.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .working(let value): try Qdrant.ConsensusThreadStatus.Working.coder.json(value)
                case .stopped(let value): try Qdrant.ConsensusThreadStatus.Stopped.coder.json(value)
                case .stoppedWithErr(let value): try Qdrant.ConsensusThreadStatus.StoppedWithErr.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Working: Hashable, Sendable, JSON.Coded {
        public let consensusThreadStatus: Qdrant.ConsensusThreadStatus.Working.ConsensusThreadStatus
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.lastUpdate = lastUpdate
            self.consensusThreadStatus = .working
        }

        private init(consensusThreadStatus: Qdrant.ConsensusThreadStatus.Working.ConsensusThreadStatus, lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.consensusThreadStatus = consensusThreadStatus
            self.lastUpdate = lastUpdate
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stopped: Hashable, Sendable, JSON.Coded {
        public let consensusThreadStatus: Qdrant.ConsensusThreadStatus.Stopped.ConsensusThreadStatus

        public init() {
            self.consensusThreadStatus = .stopped
        }

        private init(consensusThreadStatus: Qdrant.ConsensusThreadStatus.Stopped.ConsensusThreadStatus) {
            self.consensusThreadStatus = consensusThreadStatus
        }
    }
}

extension Qdrant.ConsensusThreadStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoppedWithErr: Hashable, Sendable, JSON.Coded {
        public let consensusThreadStatus: Qdrant.ConsensusThreadStatus.StoppedWithErr.ConsensusThreadStatus
        public var err: String

        public init(err: String) {
            self.err = err
            self.consensusThreadStatus = .stoppedWithErr
        }

        private init(consensusThreadStatus: Qdrant.ConsensusThreadStatus.StoppedWithErr.ConsensusThreadStatus, err: String) {
            self.consensusThreadStatus = consensusThreadStatus
            self.err = err
        }
    }
}
