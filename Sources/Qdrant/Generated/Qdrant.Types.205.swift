public import JSON

extension Qdrant {
    public enum StemmingAlgorithm: Hashable, Sendable, JSON.Coded {
        indirect case snowballParams(Qdrant.SnowballParams)
        indirect case disabledStemmerParams(Qdrant.DisabledStemmerParams)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("snowball") { return .snowballParams(try Qdrant.SnowballParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("none") { return .disabledStemmerParams(try Qdrant.DisabledStemmerParams.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .snowballParams(let value): try Qdrant.SnowballParams.coder.json(value)
                    case .disabledStemmerParams(let value): try Qdrant.DisabledStemmerParams.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
