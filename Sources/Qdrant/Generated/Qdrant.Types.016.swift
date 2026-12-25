public import JSON

extension Qdrant {
    public enum ShardKeySelector: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ShardKey)
        indirect case list([Qdrant.ShardKey])
        indirect case shardKeyWithFallback(Qdrant.ShardKeyWithFallback)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["fallback", "target"]) { return .shardKeyWithFallback(try Qdrant.ShardKeyWithFallback.coder.parse(json: json)) }
                    if true { return .any(try Qdrant.ShardKey.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(Qdrant.ShardKey.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ShardKey.coder.json(value)
                    case .list(let value): try JSON.Array(Qdrant.ShardKey.coder).json(value)
                    case .shardKeyWithFallback(let value): try Qdrant.ShardKeyWithFallback.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
