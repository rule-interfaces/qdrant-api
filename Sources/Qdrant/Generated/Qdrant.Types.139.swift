public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicateShard: Hashable, Sendable, JSON.Coded {
        public var shardId: Int64
        public var toPeerId: Int64
        public var fromPeerId: Int64
        public var method: Qdrant.ReplicateShard.Method?

        public init(shardId: Int64, toPeerId: Int64, fromPeerId: Int64, method: Qdrant.ReplicateShard.Method? = nil) {
            self.shardId = shardId
            self.toPeerId = toPeerId
            self.fromPeerId = fromPeerId
            self.method = method
        }
    }
}

extension Qdrant.ReplicateShard.Method {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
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

extension Qdrant.ReplicateShard {
    public enum Method: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ReplicateShard.Method.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("stream_records"), .string("snapshot"), .string("wal_delta"), .string("resharding_stream_records")].contains(json) {
                        return .choice(try Qdrant.ReplicateShard.Method.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.ReplicateShard.Method.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
