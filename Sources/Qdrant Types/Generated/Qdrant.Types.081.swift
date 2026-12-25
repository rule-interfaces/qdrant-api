public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoredPoint: Hashable, Sendable, JSON.Coded {
        public var id: Qdrant.ExtendedPointId
        public var version: UInt64
        public var score: Double
        public var payload: Qdrant.ScoredPoint.Payload?
        public var vector: Qdrant.ScoredPoint.Vector?
        public var shardKey: Qdrant.ScoredPoint.ShardKey?
        public var orderValue: Qdrant.ScoredPoint.OrderValue?
        public var prefetch: [Qdrant.ScoredPoint.Prefetch]?

        public init(
            id: Qdrant.ExtendedPointId,
            version: UInt64,
            score: Double,
            payload: Qdrant.ScoredPoint.Payload? = nil,
            vector: Qdrant.ScoredPoint.Vector? = nil,
            shardKey: Qdrant.ScoredPoint.ShardKey? = nil,
            orderValue: Qdrant.ScoredPoint.OrderValue? = nil,
            prefetch: [Qdrant.ScoredPoint.Prefetch]? = nil
        ) {
            self.id = id
            self.version = version
            self.score = score
            self.payload = payload
            self.vector = vector
            self.shardKey = shardKey
            self.orderValue = orderValue
            self.prefetch = prefetch
        }
    }
}

extension Qdrant.ScoredPoint.Payload {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .payload(try JSON.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try JSON.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ScoredPoint.Vector {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .vectorStructOutput(try Qdrant.VectorStructOutput.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vectorStructOutput(let value): try Qdrant.VectorStructOutput.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ScoredPoint.ShardKey {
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

extension Qdrant.ScoredPoint.OrderValue {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .orderValue(try Qdrant.OrderValue.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .orderValue(let value): try Qdrant.OrderValue.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ScoredPoint.Prefetch {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .prefetchResult(try Qdrant.PrefetchResult.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prefetchResult(let value): try Qdrant.PrefetchResult.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ScoredPoint {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.ScoredPoint {
    public enum Vector: Hashable, Sendable, JSON.Coded {
        indirect case vectorStructOutput(Qdrant.VectorStructOutput)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.ScoredPoint {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKey(Qdrant.ShardKey)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.ScoredPoint {
    public enum OrderValue: Hashable, Sendable, JSON.Coded {
        indirect case orderValue(Qdrant.OrderValue)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.ScoredPoint {
    public enum Prefetch: Hashable, Sendable, JSON.Coded {
        indirect case prefetchResult(Qdrant.PrefetchResult)
        indirect case any(JSON)
        case other(JSON)
    }
}
