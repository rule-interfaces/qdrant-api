public import JSON

extension Qdrant {
    public enum AnyVariants: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case listValue([Int64])
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(String.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValue(try JSON.Array(Int64.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .listValue(let value): try JSON.Array(Int64.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
