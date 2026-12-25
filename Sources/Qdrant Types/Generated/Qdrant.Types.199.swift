public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedShardTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: UInt32
        public var replicas: [Qdrant.DistributedReplicaTelemetry]
        public var key: Qdrant.DistributedShardTelemetry.Key?

        public init(id: UInt32, replicas: [Qdrant.DistributedReplicaTelemetry], key: Qdrant.DistributedShardTelemetry.Key? = nil) {
            self.id = id
            self.replicas = replicas
            self.key = key
        }
    }
}

extension Qdrant.DistributedShardTelemetry.Key {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKey(try Qdrant.ShardKey.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKey(let value): try Qdrant.ShardKey.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DistributedShardTelemetry {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case shardKey(Qdrant.ShardKey)
        indirect case any(JSON)
        case other(JSON)
    }
}
