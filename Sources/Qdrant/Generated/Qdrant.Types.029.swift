public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupLocation: Hashable, Sendable, JSON.Coded {
        public var collection: String
        public var vector: String?
        public var shardKey: Qdrant.LookupLocation.ShardKey?

        public init(collection: String, vector: String? = nil, shardKey: Qdrant.LookupLocation.ShardKey? = nil) {
            self.collection = collection
            self.vector = vector
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.LookupLocation {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ShardKeySelector)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.ShardKeySelector.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ShardKeySelector.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
