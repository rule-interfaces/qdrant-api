public import JSON

extension Qdrant {
    public enum VectorStruct: Hashable, Sendable, JSON.Coded {
        indirect case numberList([Double])
        indirect case numberListList([[Double]])
        indirect case object([String: Qdrant.Vector])
        indirect case document(Qdrant.Document)
        indirect case image(Qdrant.Image)
        indirect case inferenceObject(Qdrant.InferenceObject)
        case other(JSON)
    }
}

extension Qdrant.VectorStruct {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["model", "text"]) { return .document(try Qdrant.Document.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["image", "model"]) { return .image(try Qdrant.Image.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["model", "object"]) { return .inferenceObject(try Qdrant.InferenceObject.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberListList(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Qdrant.Vector.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .numberListList(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .object(let value): try JSON.Dictionary(Qdrant.Vector.coder).json(value)
                case .document(let value): try Qdrant.Document.coder.json(value)
                case .image(let value): try Qdrant.Image.coder.json(value)
                case .inferenceObject(let value): try Qdrant.InferenceObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
