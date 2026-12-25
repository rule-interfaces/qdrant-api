public import JSON

extension Qdrant {
    public enum PointInsertOperations: Hashable, Sendable, JSON.Coded {
        indirect case pointsBatch(Qdrant.PointsBatch)
        indirect case pointsList(Qdrant.PointsList)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["batch"]) { return .pointsBatch(try Qdrant.PointsBatch.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["points"]) { return .pointsList(try Qdrant.PointsList.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .pointsBatch(let value): try Qdrant.PointsBatch.coder.json(value)
                    case .pointsList(let value): try Qdrant.PointsList.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
