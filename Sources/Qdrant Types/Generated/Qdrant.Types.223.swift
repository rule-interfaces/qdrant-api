public import JSON

extension Qdrant {
    public enum BatchVectorStruct: Hashable, Sendable, JSON.Coded {
        indirect case numberListList([[Double]])
        indirect case numberListListList([[[Double]]])
        indirect case object([String: [Qdrant.Vector]])
        indirect case documentList([Qdrant.Document])
        indirect case imageList([Qdrant.Image])
        indirect case inferenceObjectList([Qdrant.InferenceObject])
        case other(JSON)
    }
}

extension Qdrant.BatchVectorStruct {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberListList(try JSON.Array(JSON.Array(Double.coder)).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberListListList(try JSON.Array(JSON.Array(JSON.Array(Double.coder))).parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(Qdrant.Vector.coder)).parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .documentList(try JSON.Array(Qdrant.Document.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .imageList(try JSON.Array(Qdrant.Image.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .inferenceObjectList(try JSON.Array(Qdrant.InferenceObject.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberListList(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .numberListListList(let value): try JSON.Array(JSON.Array(JSON.Array(Double.coder))).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(Qdrant.Vector.coder)).json(value)
                case .documentList(let value): try JSON.Array(Qdrant.Document.coder).json(value)
                case .imageList(let value): try JSON.Array(Qdrant.Image.coder).json(value)
                case .inferenceObjectList(let value): try JSON.Array(Qdrant.InferenceObject.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
