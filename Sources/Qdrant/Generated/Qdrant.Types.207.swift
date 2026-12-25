public import JSON

extension Qdrant {
    public enum Match: Hashable, Sendable, JSON.Coded {
        indirect case matchValue(Qdrant.MatchValue)
        indirect case matchText(Qdrant.MatchText)
        indirect case matchTextAny(Qdrant.MatchTextAny)
        indirect case matchPhrase(Qdrant.MatchPhrase)
        indirect case matchPrefix(Qdrant.MatchPrefix)
        indirect case matchSubstring(Qdrant.MatchSubstring)
        indirect case matchAny(Qdrant.MatchAny)
        indirect case matchExcept(Qdrant.MatchExcept)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["value"]) { return .matchValue(try Qdrant.MatchValue.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["text"]) { return .matchText(try Qdrant.MatchText.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["text_any"]) { return .matchTextAny(try Qdrant.MatchTextAny.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["phrase"]) { return .matchPhrase(try Qdrant.MatchPhrase.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["prefix"]) { return .matchPrefix(try Qdrant.MatchPrefix.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["substring"]) { return .matchSubstring(try Qdrant.MatchSubstring.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["any"]) { return .matchAny(try Qdrant.MatchAny.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["except"]) { return .matchExcept(try Qdrant.MatchExcept.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .matchValue(let value): try Qdrant.MatchValue.coder.json(value)
                    case .matchText(let value): try Qdrant.MatchText.coder.json(value)
                    case .matchTextAny(let value): try Qdrant.MatchTextAny.coder.json(value)
                    case .matchPhrase(let value): try Qdrant.MatchPhrase.coder.json(value)
                    case .matchPrefix(let value): try Qdrant.MatchPrefix.coder.json(value)
                    case .matchSubstring(let value): try Qdrant.MatchSubstring.coder.json(value)
                    case .matchAny(let value): try Qdrant.MatchAny.coder.json(value)
                    case .matchExcept(let value): try Qdrant.MatchExcept.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
