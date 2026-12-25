public import JSON

extension Qdrant {
    public enum VectorOutput: Hashable, Sendable, JSON.Coded {
        indirect case numberList([Double])
        indirect case sparseVector(Qdrant.SparseVector)
        indirect case numberListList([[Double]])
        case other(JSON)
    }
}

extension Qdrant.VectorOutput {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["indices", "values"]) { return .sparseVector(try Qdrant.SparseVector.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberListList(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .sparseVector(let value): try Qdrant.SparseVector.coder.json(value)
                case .numberListList(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
