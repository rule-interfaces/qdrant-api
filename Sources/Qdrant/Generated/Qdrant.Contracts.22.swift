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
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                _ query: Qdrant.API.Collections.Points.Batch.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Points.Batch.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Batch.Reply.Create
        }
    }
}

extension Qdrant.API.Collections.Points.Batch: HTTP.Interface {}

extension Qdrant.API.Collections.Points.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/batch"
        HTTP.Query.form(Qdrant.API.Collections.Points.Batch.Request.CreateQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Points.Batch.Request.Create.self)
    }
}

extension Qdrant.API.Collections.Points.Batch {
    public enum Request {}
}

extension Qdrant.API.Collections.Points.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: Qdrant.API.Collections.Points.Batch.Request.CreateQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: Qdrant.API.Collections.Points.Batch.Request.CreateQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Points.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operations: [Qdrant.UpdateOperation]

        public init(operations: [Qdrant.UpdateOperation]) {
            self.operations = operations
        }
    }
}

extension Qdrant.API.Collections.Points.Batch {
    public enum Reply {}
}

extension Qdrant.API.Collections.Points.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Points.Batch.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: [Qdrant.UpdateResult]?

        public init(usage: Qdrant.API.Collections.Points.Batch.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: [Qdrant.UpdateResult]? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Points.Batch.Request.CreateQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded {
        case weak
        case medium
        case strong
    }
}

extension Qdrant.API.Collections.Points.Batch.Reply.Create {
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
