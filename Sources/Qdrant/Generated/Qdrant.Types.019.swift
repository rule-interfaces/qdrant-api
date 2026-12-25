public import JSON

extension Qdrant {
    public enum WithPayloadInterface: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case list([String])
        indirect case any(Qdrant.PayloadSelector)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    if true { return .any(try Qdrant.PayloadSelector.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .flag(let value): try Bool.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .any(let value): try Qdrant.PayloadSelector.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
