public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointGroup: Hashable, Sendable, JSON.Coded {
        public var hits: [Qdrant.ScoredPoint]
        public var id: Qdrant.GroupId
        public var lookup: Qdrant.PointGroup.Lookup?

        public init(hits: [Qdrant.ScoredPoint], id: Qdrant.GroupId, lookup: Qdrant.PointGroup.Lookup? = nil) {
            self.hits = hits
            self.id = id
            self.lookup = lookup
        }
    }
}

extension Qdrant.PointGroup {
    public enum Lookup: Hashable, Sendable, JSON.Coded {
        indirect case record(Qdrant.Record)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["id"]) { return .record(try Qdrant.Record.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .record(let value): try Qdrant.Record.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
