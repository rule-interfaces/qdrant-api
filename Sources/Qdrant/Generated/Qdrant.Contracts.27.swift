public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Qdrant.API.Collections.Points {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var batch: Qdrant.API.Collections.Points.Query.Batch { get }
            var groups: Qdrant.API.Collections.Points.Query.Groups { get }
            func create(
                collectionName: String,
                _ query: Qdrant.API.Collections.Points.Query.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Points.Query.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Query.Reply.Create
        }
    }
}

extension Qdrant.API.Collections.Points.Query: HTTP.Interface {}

extension Qdrant.API.Collections.Points.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/query"
        HTTP.Query.form(Qdrant.API.Collections.Points.Query.Request.CreateQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Points.Query.Request.Create.self)
    }
}

extension Qdrant.API.Collections.Points.Query {
    public enum Request {}
}

extension Qdrant.API.Collections.Points.Query.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: Qdrant.API.Collections.Points.Query.Request.CreateQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: Qdrant.API.Collections.Points.Query.Request.CreateQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.API.Collections.Points.Query.Request.Create.ShardKey?
        public var prefetch: Qdrant.API.Collections.Points.Query.Request.Create.Prefetch?
        public var query: Qdrant.API.Collections.Points.Query.Request.Create.Query?
        public var using: String?
        public var filter: Qdrant.API.Collections.Points.Query.Request.Create.Filter?
        public var params: Qdrant.API.Collections.Points.Query.Request.Create.Params?
        public var scoreThreshold: Double?
        public var limit: Int64?
        public var offset: Int64?
        public var withVector: Qdrant.API.Collections.Points.Query.Request.Create.WithVector?
        public var withPayload: Qdrant.API.Collections.Points.Query.Request.Create.WithPayload?
        public var lookupFrom: Qdrant.API.Collections.Points.Query.Request.Create.LookupFrom?
        public var withPrefetchScores: Qdrant.API.Collections.Points.Query.Request.Create.WithPrefetchScores?

        public init(
            shardKey: Qdrant.API.Collections.Points.Query.Request.Create.ShardKey? = nil,
            prefetch: Qdrant.API.Collections.Points.Query.Request.Create.Prefetch? = nil,
            query: Qdrant.API.Collections.Points.Query.Request.Create.Query? = nil,
            using: String? = nil,
            filter: Qdrant.API.Collections.Points.Query.Request.Create.Filter? = nil,
            params: Qdrant.API.Collections.Points.Query.Request.Create.Params? = nil,
            scoreThreshold: Double? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            withVector: Qdrant.API.Collections.Points.Query.Request.Create.WithVector? = nil,
            withPayload: Qdrant.API.Collections.Points.Query.Request.Create.WithPayload? = nil,
            lookupFrom: Qdrant.API.Collections.Points.Query.Request.Create.LookupFrom? = nil,
            withPrefetchScores: Qdrant.API.Collections.Points.Query.Request.Create.WithPrefetchScores? = nil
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

extension Qdrant.API.Collections.Points.Query {
    public enum Reply {}
}

extension Qdrant.API.Collections.Points.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Points.Query.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.QueryResponse?

        public init(usage: Qdrant.API.Collections.Points.Query.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.QueryResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Request.CreateQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case majority
        case quorum
        case all
    }
}

extension Qdrant.API.Collections.Points.Query.Request.CreateQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(Qdrant.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice)
        public static var fields: Qdrant.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = Qdrant.read(Int64.fields, node) { return .integer(value) }
                    if let value = Qdrant.read(Qdrant.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice.fields, node) { return .choice(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .integer(let value): try Int64.fields.serialize(value, into: &node)
                    case .choice(let value): try Qdrant.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Request.Create {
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

extension Qdrant.API.Collections.Points.Query.Request.Create {
    public enum Prefetch: Hashable, Sendable, JSON.Coded {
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

extension Qdrant.API.Collections.Points.Query.Request.Create {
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

extension Qdrant.API.Collections.Points.Query.Request.Create {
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

extension Qdrant.API.Collections.Points.Query.Request.Create {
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

extension Qdrant.API.Collections.Points.Query.Request.Create {
    public enum WithVector: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.WithVector)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.WithVector.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.WithVector.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Request.Create {
    public enum WithPayload: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.WithPayloadInterface)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.WithPayloadInterface.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.WithPayloadInterface.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Request.Create {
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

extension Qdrant.API.Collections.Points.Query.Request.Create {
    public enum WithPrefetchScores: Hashable, Sendable, JSON.Coded {
        indirect case any(Bool)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Bool.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Bool.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .usage(try Qdrant.Usage.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .usage(let value): try Qdrant.Usage.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
