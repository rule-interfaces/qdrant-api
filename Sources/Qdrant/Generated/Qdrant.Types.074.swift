public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSelector: Hashable, Sendable, JSON.Coded {
        public var filter: Qdrant.Filter
        public var shardKey: Qdrant.FilterSelector.ShardKey?

        public init(filter: Qdrant.Filter, shardKey: Qdrant.FilterSelector.ShardKey? = nil) {
            self.filter = filter
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.FilterSelector {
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
