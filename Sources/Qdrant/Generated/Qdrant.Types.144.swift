public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestartTransfer: Hashable, Sendable, JSON.Coded {
        public var shardId: Int64
        public var fromPeerId: Int64
        public var toPeerId: Int64
        public var method: Qdrant.RestartTransfer.Method

        public init(shardId: Int64, fromPeerId: Int64, toPeerId: Int64, method: Qdrant.RestartTransfer.Method) {
            self.shardId = shardId
            self.fromPeerId = fromPeerId
            self.toPeerId = toPeerId
            self.method = method
        }
    }
}

extension Qdrant.RestartTransfer {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case streamRecords
        case snapshot
        case walDelta
        case reshardingStreamRecords
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "stream_records": .streamRecords
                case "snapshot": .snapshot
                case "wal_delta": .walDelta
                case "resharding_stream_records": .reshardingStreamRecords
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .streamRecords: "stream_records"
            case .snapshot: "snapshot"
            case .walDelta: "wal_delta"
            case .reshardingStreamRecords: "resharding_stream_records"
            case .other(let value): value
            }
        }
    }
}
