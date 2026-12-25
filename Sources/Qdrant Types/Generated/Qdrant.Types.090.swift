public import JSON

extension Qdrant {
    public enum VectorStructOutput: Hashable, Sendable, JSON.Coded {
        indirect case numberList([Double])
        indirect case numberListList([[Double]])
        indirect case object([String: Qdrant.VectorOutput])
        case other(JSON)
    }
}

extension Qdrant.VectorStructOutput {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberListList(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Qdrant.VectorOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .numberListList(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .object(let value): try JSON.Dictionary(Qdrant.VectorOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
