public import JSON

extension Qdrant {
    public enum VectorStructOutput: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case listValue([[Double]])
        indirect case object([String: Qdrant.VectorOutput])
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(Double.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValue(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) }
                    if json.isObject { return .object(try JSON.Dictionary(Qdrant.VectorOutput.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(Double.coder).json(value)
                    case .listValue(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                    case .object(let value): try JSON.Dictionary(Qdrant.VectorOutput.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
