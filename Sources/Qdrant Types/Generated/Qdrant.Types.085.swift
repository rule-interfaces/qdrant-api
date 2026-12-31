public import JSON

extension Qdrant {
    public enum VectorInput: Hashable, Sendable, JSON.Coded {
        indirect case numberList([Double])
        indirect case sparseVector(Qdrant.SparseVector)
        indirect case numberLists([[Double]])
        indirect case any(Qdrant.ExtendedPointId)
        indirect case document(Qdrant.Document)
        indirect case image(Qdrant.Image)
        indirect case inferenceObject(Qdrant.InferenceObject)
        case other(JSON)
    }
}

extension Qdrant.VectorInput {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["indices", "values"]) { return .sparseVector(try Qdrant.SparseVector.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["model", "text"]) { return .document(try Qdrant.Document.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["image", "model"]) { return .image(try Qdrant.Image.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["model", "object"]) { return .inferenceObject(try Qdrant.InferenceObject.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberLists(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) }
                if json.isNumber || json.isString { return .any(try Qdrant.ExtendedPointId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .sparseVector(let value): try Qdrant.SparseVector.coder.json(value)
                case .numberLists(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .any(let value): try Qdrant.ExtendedPointId.coder.json(value)
                case .document(let value): try Qdrant.Document.coder.json(value)
                case .image(let value): try Qdrant.Image.coder.json(value)
                case .inferenceObject(let value): try Qdrant.InferenceObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
