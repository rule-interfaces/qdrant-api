public import JSON

extension Qdrant {
    public enum AnyVariants: Hashable, Sendable, JSON.Coded {
        indirect case textList([String])
        indirect case integerList([Int64])
        case other(JSON)
    }
}

extension Qdrant.AnyVariants {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .integerList(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
