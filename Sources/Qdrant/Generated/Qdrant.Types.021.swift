public import JSON

extension Qdrant {
    public enum OrderByInterface: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case orderBy(Qdrant.OrderBy)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["key"]) { return .orderBy(try Qdrant.OrderBy.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .orderBy(let value): try Qdrant.OrderBy.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
