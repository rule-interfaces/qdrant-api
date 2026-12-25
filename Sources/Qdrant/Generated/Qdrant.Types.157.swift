public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPayload: Hashable, Sendable, JSON.Coded {
        public var payload: JSON
        public var points: [Qdrant.ExtendedPointId]?
        public var filter: Qdrant.SetPayload.Filter?
        public var shardKey: Qdrant.SetPayload.ShardKey?
        public var key: String?

        public init(payload: JSON, points: [Qdrant.ExtendedPointId]? = nil, filter: Qdrant.SetPayload.Filter? = nil, shardKey: Qdrant.SetPayload.ShardKey? = nil, key: String? = nil) {
            self.payload = payload
            self.points = points
            self.filter = filter
            self.shardKey = shardKey
            self.key = key
        }
    }
}

extension Qdrant.SetPayload {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .filter(try Qdrant.Filter.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .filter(let value): try Qdrant.Filter.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.SetPayload {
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
