public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prefetch: Hashable, Sendable, JSON.Coded {
        public var prefetch: Qdrant.Prefetch.PrefetchValue?
        public var query: Qdrant.Prefetch.Query?
        public var using: String?
        public var filter: Qdrant.Prefetch.Filter?
        public var params: Qdrant.Prefetch.Params?
        public var scoreThreshold: Double?
        public var limit: Int64?
        public var lookupFrom: Qdrant.Prefetch.LookupFrom?

        public init(
            prefetch: Qdrant.Prefetch.PrefetchValue? = nil,
            query: Qdrant.Prefetch.Query? = nil,
            using: String? = nil,
            filter: Qdrant.Prefetch.Filter? = nil,
            params: Qdrant.Prefetch.Params? = nil,
            scoreThreshold: Double? = nil,
            limit: Int64? = nil,
            lookupFrom: Qdrant.Prefetch.LookupFrom? = nil
        ) {
            self.prefetch = prefetch
            self.query = query
            self.using = using
            self.filter = filter
            self.params = params
            self.scoreThreshold = scoreThreshold
            self.limit = limit
            self.lookupFrom = lookupFrom
        }
    }
}

extension Qdrant.Prefetch {
    public enum PrefetchValue: Hashable, Sendable, JSON.Coded {
        indirect case prefetch(Qdrant.Prefetch)
        indirect case list([Qdrant.Prefetch])
        indirect case any(JSON)
        case other(JSON)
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
}

extension Qdrant.Prefetch {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.QueryInterface)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.QueryInterface.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.QueryInterface.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.Prefetch {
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

extension Qdrant.Prefetch {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case searchParams(Qdrant.SearchParams)
        indirect case any(JSON)
        case other(JSON)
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
}

extension Qdrant.Prefetch {
    public enum LookupFrom: Hashable, Sendable, JSON.Coded {
        indirect case lookupLocation(Qdrant.LookupLocation)
        indirect case any(JSON)
        case other(JSON)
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
}
