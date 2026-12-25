public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardTransferInfo: Hashable, Sendable, JSON.Coded {
        public var shardId: UInt32
        public var from: UInt64
        public var to: UInt64
        public var sync: Bool
        public var toShardId: UInt32?
        public var method: Qdrant.ShardTransferInfo.Method?
        public var comment: String?

        public init(shardId: UInt32, from: UInt64, to: UInt64, sync: Bool, toShardId: UInt32? = nil, method: Qdrant.ShardTransferInfo.Method? = nil, comment: String? = nil) {
            self.shardId = shardId
            self.from = from
            self.to = to
            self.sync = sync
            self.toShardId = toShardId
            self.method = method
            self.comment = comment
        }
    }
}

extension Qdrant.ShardTransferInfo.Method.Choice {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .streamRecords: "stream_records"
        case .snapshot: "snapshot"
        case .walDelta: "wal_delta"
        case .reshardingStreamRecords: "resharding_stream_records"
        case .other(let value): value
        }
    }
}

extension Qdrant.ShardTransferInfo.Method {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("stream_records"), .string("snapshot"), .string("wal_delta"), .string("resharding_stream_records")].contains(json) {
                    return .choice(try Qdrant.ShardTransferInfo.Method.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.ShardTransferInfo.Method.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ShardTransferInfo.Method {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case streamRecords
        case snapshot
        case walDelta
        case reshardingStreamRecords
        case other(String)
    }
}

extension Qdrant.ShardTransferInfo {
    public enum Method: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ShardTransferInfo.Method.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
