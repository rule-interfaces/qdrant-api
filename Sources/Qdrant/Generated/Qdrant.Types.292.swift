public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteShardTelemetry: Hashable, Sendable, JSON.Coded {
        public var shardId: Int64
        public var peerId: Int64
        public var searches: Qdrant.RemoteShardTelemetry.Searches?
        public var updates: Qdrant.RemoteShardTelemetry.Updates?

        public init(shardId: Int64, peerId: Int64, searches: Qdrant.RemoteShardTelemetry.Searches? = nil, updates: Qdrant.RemoteShardTelemetry.Updates? = nil) {
            self.shardId = shardId
            self.peerId = peerId
            self.searches = searches
            self.updates = updates
        }
    }
}

extension Qdrant.RemoteShardTelemetry {
    public enum Searches: Hashable, Sendable, JSON.Coded {
        indirect case operationDurationStatistics(Qdrant.OperationDurationStatistics)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["count"]) { return .operationDurationStatistics(try Qdrant.OperationDurationStatistics.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .operationDurationStatistics(let value): try Qdrant.OperationDurationStatistics.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.RemoteShardTelemetry {
    public enum Updates: Hashable, Sendable, JSON.Coded {
        indirect case operationDurationStatistics(Qdrant.OperationDurationStatistics)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["count"]) { return .operationDurationStatistics(try Qdrant.OperationDurationStatistics.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .operationDurationStatistics(let value): try Qdrant.OperationDurationStatistics.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
