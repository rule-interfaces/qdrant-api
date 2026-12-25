public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryResponse: Hashable, Sendable, JSON.Coded {
        public var points: [Qdrant.ScoredPoint]
        public var error: Qdrant.QueryResponse.ErrorValue?

        public init(points: [Qdrant.ScoredPoint], error: Qdrant.QueryResponse.ErrorValue? = nil) {
            self.points = points
            self.error = error
        }
    }
}

extension Qdrant.QueryResponse {
    public enum ErrorValue: Hashable, Sendable, JSON.Coded {
        indirect case queryBatchError(Qdrant.QueryBatchError)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["code", "message"]) { return .queryBatchError(try Qdrant.QueryBatchError.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .queryBatchError(let value): try Qdrant.QueryBatchError.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
