public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRequest: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.QueryRequest.ShardKey?
        public var prefetch: Qdrant.QueryRequest.Prefetch?
        public var query: Qdrant.QueryRequest.Query?
        public var using: String?
        public var filter: Qdrant.QueryRequest.Filter?
        public var params: Qdrant.QueryRequest.Params?
        public var scoreThreshold: Double?
        public var limit: UInt?
        public var offset: UInt?
        public var withVector: Qdrant.QueryRequest.WithVector?
        public var withPayload: Qdrant.QueryRequest.WithPayload?
        public var lookupFrom: Qdrant.QueryRequest.LookupFrom?
        public var withPrefetchScores: Qdrant.QueryRequest.WithPrefetchScores?

        public init(
            shardKey: Qdrant.QueryRequest.ShardKey? = nil,
            prefetch: Qdrant.QueryRequest.Prefetch? = nil,
            query: Qdrant.QueryRequest.Query? = nil,
            using: String? = nil,
            filter: Qdrant.QueryRequest.Filter? = nil,
            params: Qdrant.QueryRequest.Params? = nil,
            scoreThreshold: Double? = nil,
            limit: UInt? = nil,
            offset: UInt? = nil,
            withVector: Qdrant.QueryRequest.WithVector? = nil,
            withPayload: Qdrant.QueryRequest.WithPayload? = nil,
            lookupFrom: Qdrant.QueryRequest.LookupFrom? = nil,
            withPrefetchScores: Qdrant.QueryRequest.WithPrefetchScores? = nil
        ) {
            self.shardKey = shardKey
            self.prefetch = prefetch
            self.query = query
            self.using = using
            self.filter = filter
            self.params = params
            self.scoreThreshold = scoreThreshold
            self.limit = limit
            self.offset = offset
            self.withVector = withVector
            self.withPayload = withPayload
            self.lookupFrom = lookupFrom
            self.withPrefetchScores = withPrefetchScores
        }
    }
}

extension Qdrant.QueryRequest.ShardKey {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKeySelector(try Qdrant.ShardKeySelector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKeySelector(let value): try Qdrant.ShardKeySelector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.Prefetch {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .prefetch(try Qdrant.Prefetch.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Qdrant.Prefetch.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prefetch(let value): try Qdrant.Prefetch.coder.json(value)
                case .list(let value): try JSON.Array(Qdrant.Prefetch.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.Query {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .queryInterface(try Qdrant.QueryInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryInterface(let value): try Qdrant.QueryInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.Filter {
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

extension Qdrant.QueryRequest.Params {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .searchParams(try Qdrant.SearchParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchParams(let value): try Qdrant.SearchParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.WithVector {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withVector(try Qdrant.WithVector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withVector(let value): try Qdrant.WithVector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.WithPayload {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withPayloadInterface(try Qdrant.WithPayloadInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withPayloadInterface(let value): try Qdrant.WithPayloadInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.LookupFrom {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["collection"]) { return .lookupLocation(try Qdrant.LookupLocation.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .lookupLocation(let value): try Qdrant.LookupLocation.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest.WithPrefetchScores {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withPrefetchScores(try Bool.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withPrefetchScores(let value): try Bool.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryRequest {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum Prefetch: Hashable, Sendable, JSON.Coded {
        indirect case prefetch(Qdrant.Prefetch)
        indirect case list([Qdrant.Prefetch])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case queryInterface(Qdrant.QueryInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case searchParams(Qdrant.SearchParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum WithVector: Hashable, Sendable, JSON.Coded {
        indirect case withVector(Qdrant.WithVector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum WithPayload: Hashable, Sendable, JSON.Coded {
        indirect case withPayloadInterface(Qdrant.WithPayloadInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum LookupFrom: Hashable, Sendable, JSON.Coded {
        indirect case lookupLocation(Qdrant.LookupLocation)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.QueryRequest {
    public enum WithPrefetchScores: Hashable, Sendable, JSON.Coded {
        indirect case withPrefetchScores(Bool)
        indirect case any(JSON)
        case other(JSON)
    }
}
