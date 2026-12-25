public import JSON

extension Qdrant {
    public enum CollectionTelemetryEnum: Hashable, Sendable, JSON.Coded {
        indirect case collectionTelemetry(Qdrant.CollectionTelemetry)
        indirect case collectionsAggregatedTelemetry(Qdrant.CollectionsAggregatedTelemetry)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["optimizers_status", "params", "vectors"]) {
                        return .collectionsAggregatedTelemetry(try Qdrant.CollectionsAggregatedTelemetry.coder.parse(json: json))
                    }
                    if json.isObject && Qdrant.has(json, ["id"]) { return .collectionTelemetry(try Qdrant.CollectionTelemetry.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .collectionTelemetry(let value): try Qdrant.CollectionTelemetry.coder.json(value)
                    case .collectionsAggregatedTelemetry(let value): try Qdrant.CollectionsAggregatedTelemetry.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
