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
public import Qdrant_Types

extension QdrantContracts.API.Collections.Points.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Query.Batch.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Points.Query.Batch.Request.Create
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch: HTTP.Interface {}

extension QdrantContracts.API.Collections.Points.Query.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/query/batch"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Query.Batch.Request.CreateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.self)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: Qdrant.ReadConsistencyForm?
        public var timeout: Int64?

        public init(consistency: Qdrant.ReadConsistencyForm? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var searches: [Qdrant.QueryRequest]
        public var onError: QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError?

        public init(searches: [Qdrant.QueryRequest], onError: QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError? = nil) {
            self.searches = searches
            self.onError = onError
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: [Qdrant.QueryResponse]?

        public init(usage: QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: [Qdrant.QueryResponse]? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail_batch": .failBatch
            case "fail_query": .failQuery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failBatch: "fail_batch"
        case .failQuery: "fail_query"
        case .other(let value): value
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("fail_batch"), .string("fail_query")].contains(json) {
                    return .choice(try QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failBatch
        case failQuery
        case other(String)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Request.Create {
    public enum OnError: Hashable, Sendable, JSON.Coded {
        indirect case choice(QdrantContracts.API.Collections.Points.Query.Batch.Request.Create.OnError.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
