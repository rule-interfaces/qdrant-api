public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoverInput: Hashable, Sendable, JSON.Coded {
        public var target: Qdrant.VectorInput
        public var context: Qdrant.DiscoverInput.Context

        public init(target: Qdrant.VectorInput, context: Qdrant.DiscoverInput.Context) {
            self.target = target
            self.context = context
        }
    }
}

extension Qdrant.DiscoverInput {
    public enum Context: Hashable, Sendable, JSON.Coded {
        indirect case contextPair(Qdrant.ContextPair)
        indirect case list([Qdrant.ContextPair])
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["negative", "positive"]) { return .contextPair(try Qdrant.ContextPair.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(Qdrant.ContextPair.coder).parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .contextPair(let value): try Qdrant.ContextPair.coder.json(value)
                    case .list(let value): try JSON.Array(Qdrant.ContextPair.coder).json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
