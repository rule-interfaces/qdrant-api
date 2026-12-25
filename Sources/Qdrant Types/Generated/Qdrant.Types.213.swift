public import JSON

extension Qdrant {
    public enum DocumentOptions: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case bm25Config(Qdrant.Bm25Config)
        case other(JSON)
    }
}

extension Qdrant.DocumentOptions {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .bm25Config(try Qdrant.Bm25Config.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .bm25Config(let value): try Qdrant.Bm25Config.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
