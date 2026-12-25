public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedShardTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var replicas: [Qdrant.DistributedReplicaTelemetry]
        public var key: Qdrant.DistributedShardTelemetry.Key?

        public init(id: Int64, replicas: [Qdrant.DistributedReplicaTelemetry], key: Qdrant.DistributedShardTelemetry.Key? = nil) {
            self.id = id
            self.replicas = replicas
            self.key = key
        }
    }
}

extension Qdrant.DistributedShardTelemetry {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ShardKey)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.ShardKey.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ShardKey.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
