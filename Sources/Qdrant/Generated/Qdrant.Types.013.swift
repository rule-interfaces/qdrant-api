public import JSON

extension Qdrant {
    public enum PointsSelector: Hashable, Sendable, JSON.Coded {
        indirect case pointIdsList(Qdrant.PointIdsList)
        indirect case filterSelector(Qdrant.FilterSelector)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["points"]) { return .pointIdsList(try Qdrant.PointIdsList.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["filter"]) { return .filterSelector(try Qdrant.FilterSelector.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .pointIdsList(let value): try Qdrant.PointIdsList.coder.json(value)
                    case .filterSelector(let value): try Qdrant.FilterSelector.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
