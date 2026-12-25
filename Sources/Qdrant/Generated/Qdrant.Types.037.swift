public import JSON

extension Qdrant {
    public enum VectorsConfig: Hashable, Sendable, JSON.Coded {
        indirect case vectorParams(Qdrant.VectorParams)
        indirect case object([String: Qdrant.VectorParams])
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["distance", "size"]) { return .vectorParams(try Qdrant.VectorParams.coder.parse(json: json)) }
                    if json.isObject { return .object(try JSON.Dictionary(Qdrant.VectorParams.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .vectorParams(let value): try Qdrant.VectorParams.coder.json(value)
                    case .object(let value): try JSON.Dictionary(Qdrant.VectorParams.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
