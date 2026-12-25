public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedTelemetryData: Hashable, Sendable, JSON.Coded {
        public var collections: [String: Qdrant.DistributedCollectionTelemetry]
        public var cluster: Qdrant.DistributedTelemetryData.Cluster?

        public init(collections: [String: Qdrant.DistributedCollectionTelemetry], cluster: Qdrant.DistributedTelemetryData.Cluster? = nil) {
            self.collections = collections
            self.cluster = cluster
        }
    }
}

extension Qdrant.DistributedTelemetryData {
    public enum Cluster: Hashable, Sendable, JSON.Coded {
        indirect case distributedClusterTelemetry(Qdrant.DistributedClusterTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["enabled", "peers"]) { return .distributedClusterTelemetry(try Qdrant.DistributedClusterTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .distributedClusterTelemetry(let value): try Qdrant.DistributedClusterTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
