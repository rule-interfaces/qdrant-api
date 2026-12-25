public import JSON

extension Qdrant {
    public enum BatchVectorStruct: Hashable, Sendable, JSON.Coded {
        indirect case list([[Double]])
        indirect case listValue([[[Double]]])
        indirect case object([String: [Qdrant.Vector]])
        indirect case listValueValue([Qdrant.Document])
        indirect case listValueValueValue([Qdrant.Image])
        indirect case listValueValueValueValue([Qdrant.InferenceObject])
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) } catch {}
                    }
                    if json.isArray {
                        do throws(JSON.Error) { return .listValue(try JSON.Array(JSON.Array(JSON.Array(Double.coder))).parse(json: json)) } catch {}
                    }
                    if json.isObject { return .object(try JSON.Dictionary(JSON.Array(Qdrant.Vector.coder)).parse(json: json)) }
                    if json.isArray {
                        do throws(JSON.Error) { return .listValueValue(try JSON.Array(Qdrant.Document.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray {
                        do throws(JSON.Error) { return .listValueValueValue(try JSON.Array(Qdrant.Image.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValueValueValueValue(try JSON.Array(Qdrant.InferenceObject.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                    case .listValue(let value): try JSON.Array(JSON.Array(JSON.Array(Double.coder))).json(value)
                    case .object(let value): try JSON.Dictionary(JSON.Array(Qdrant.Vector.coder)).json(value)
                    case .listValueValue(let value): try JSON.Array(Qdrant.Document.coder).json(value)
                    case .listValueValueValue(let value): try JSON.Array(Qdrant.Image.coder).json(value)
                    case .listValueValueValueValue(let value): try JSON.Array(Qdrant.InferenceObject.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
