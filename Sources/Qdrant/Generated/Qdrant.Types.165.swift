public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NearestQuery: Hashable, Sendable, JSON.Coded {
        public var nearest: Qdrant.VectorInput
        public var mmr: Qdrant.NearestQuery.Mmr?

        public init(nearest: Qdrant.VectorInput, mmr: Qdrant.NearestQuery.Mmr? = nil) {
            self.nearest = nearest
            self.mmr = mmr
        }
    }
}

extension Qdrant.NearestQuery {
    public enum Mmr: Hashable, Sendable, JSON.Coded {
        indirect case mmr(Qdrant.Mmr)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .mmr(try Qdrant.Mmr.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .mmr(let value): try Qdrant.Mmr.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
