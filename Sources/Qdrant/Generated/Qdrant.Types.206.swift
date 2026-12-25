public import JSON

extension Qdrant {
    public enum TextScoringInterface: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case textScoringParams(Qdrant.TextScoringParams)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("bm25") { return .textScoringParams(try Qdrant.TextScoringParams.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .flag(let value): try Bool.coder.json(value)
                    case .textScoringParams(let value): try Qdrant.TextScoringParams.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
