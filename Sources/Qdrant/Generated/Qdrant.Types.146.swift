public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicatePoints: Hashable, Sendable, JSON.Coded {
        public var fromShardKey: Qdrant.ShardKey
        public var toShardKey: Qdrant.ShardKey
        public var filter: Qdrant.ReplicatePoints.Filter?

        public init(fromShardKey: Qdrant.ShardKey, toShardKey: Qdrant.ShardKey, filter: Qdrant.ReplicatePoints.Filter? = nil) {
            self.fromShardKey = fromShardKey
            self.toShardKey = toShardKey
            self.filter = filter
        }
    }
}

extension Qdrant.ReplicatePoints {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .filter(try Qdrant.Filter.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .filter(let value): try Qdrant.Filter.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
