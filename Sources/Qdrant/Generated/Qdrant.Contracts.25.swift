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

extension Qdrant.API.Collections.Points.Query {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                _ query: Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Points.Query.Batch.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Query.Batch.Reply.Create
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch: HTTP.Interface {}

extension Qdrant.API.Collections.Points.Query.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/query/batch"
        HTTP.Query.form(Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Points.Query.Batch.Request.Create.self)
    }
}

extension Qdrant.API.Collections.Points.Query.Batch {
    public enum Request {}
}

extension Qdrant.API.Collections.Points.Query.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var searches: [Qdrant.QueryRequest]
        public var onError: Qdrant.API.Collections.Points.Query.Batch.Request.Create.OnError?

        public init(searches: [Qdrant.QueryRequest], onError: Qdrant.API.Collections.Points.Query.Batch.Request.Create.OnError? = nil) {
            self.searches = searches
            self.onError = onError
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch {
    public enum Reply {}
}

extension Qdrant.API.Collections.Points.Query.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Points.Query.Batch.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: [Qdrant.QueryResponse]?

        public init(usage: Qdrant.API.Collections.Points.Query.Batch.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: [Qdrant.QueryResponse]? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case majority
        case quorum
        case all
    }
}

extension Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.Consistency.Choice)
        public static var fields: Qdrant.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = Qdrant.read(Int64.fields, node) { return .integer(value) }
                    if let value = Qdrant.read(Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.Consistency.Choice.fields, node) { return .choice(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .integer(let value): try Int64.fields.serialize(value, into: &node)
                    case .choice(let value): try Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery.Consistency.Choice.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch.Request.Create.OnError {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case failBatch
        case failQuery
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "fail_batch": .failBatch
                case "fail_query": .failQuery
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .failBatch: "fail_batch"
            case .failQuery: "fail_query"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch.Request.Create {
    public enum OnError: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("fail_batch"), .string("fail_query")].contains(json) {
                        return .choice(try Qdrant.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Query.Batch.Reply.Create {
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
