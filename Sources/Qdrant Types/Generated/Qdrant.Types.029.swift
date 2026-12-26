public import JSON

extension Qdrant {
    public enum QueryInterface: Hashable, Sendable, JSON.Coded {
        indirect case vectorInput(Qdrant.VectorInput)
        indirect case query(Qdrant.Query)
        case other(JSON)
    }
}

extension Qdrant.QueryInterface {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .vectorInput(try Qdrant.VectorInput.coder.parse(json: json))
                    } catch {}
                }
                if true { return .query(try Qdrant.Query.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vectorInput(let value): try Qdrant.VectorInput.coder.json(value)
                case .query(let value): try Qdrant.Query.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
