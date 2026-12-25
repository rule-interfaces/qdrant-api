public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefetchResult: Hashable, Sendable, JSON.Coded {
        public var score: Double?
        public var prefetch: [Qdrant.PrefetchResult.Prefetch]?

        public init(score: Double? = nil, prefetch: [Qdrant.PrefetchResult.Prefetch]? = nil) {
            self.score = score
            self.prefetch = prefetch
        }
    }
}

extension Qdrant.PrefetchResult {
    public enum Prefetch: Hashable, Sendable, JSON.Coded {
        indirect case prefetchResult(Qdrant.PrefetchResult)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .prefetchResult(try Qdrant.PrefetchResult.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .prefetchResult(let value): try Qdrant.PrefetchResult.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
