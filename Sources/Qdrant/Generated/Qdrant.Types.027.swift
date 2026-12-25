public import JSON

extension Qdrant {
    public enum QueryInterface: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.VectorInput)
        indirect case anyValue(Qdrant.Query)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.VectorInput.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try Qdrant.Query.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.VectorInput.coder.json(value)
                    case .anyValue(let value): try Qdrant.Query.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
