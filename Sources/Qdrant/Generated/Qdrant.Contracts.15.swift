public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Qdrant.API.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            var upload: Qdrant.API.Collections.Snapshots.Upload { get }
            var recover: Qdrant.API.Collections.Snapshots.Recover { get }
            func get(collectionName: String) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Reply.GetCollectionName
            func create(collectionName: String, _ query: Qdrant.API.Collections.Snapshots.Request.CreateQuery) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Reply.Create
            func get(collectionName: String, snapshotName: String) async throws(Qdrant.Failure) -> [Byte]
            func delete(
                collectionName: String,
                snapshotName: String,
                _ query: Qdrant.API.Collections.Snapshots.Request.DeleteQuery
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Reply.Delete
        }
    }
}

extension Qdrant.API.Collections.Snapshots: HTTP.Interface {}

extension Qdrant.API.Collections.Snapshots.GetCollectionName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "snapshots"
    }
}

extension Qdrant.API.Collections.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "snapshots"
        HTTP.Query.form(Qdrant.API.Collections.Snapshots.Request.CreateQuery.self)
    }
}

extension Qdrant.API.Collections.Snapshots.GetCollectionNameSnapshotName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "snapshots"
        \.snapshotName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Qdrant.Failure.refusal)
    }
}

extension Qdrant.API.Collections.Snapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "collections"
        \.collectionName
        "snapshots"
        \.snapshotName
        HTTP.Query.form(Qdrant.API.Collections.Snapshots.Request.DeleteQuery.self)
    }
}

extension Qdrant.API.Collections.Snapshots {
    public enum Request {}
}

extension Qdrant.API.Collections.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension Qdrant.API.Collections.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension Qdrant.API.Collections.Snapshots {
    public enum Reply {}
}

extension Qdrant.API.Collections.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCollectionName: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Snapshots.Reply.GetCollectionName.Usage?
        public var time: Double?
        public var status: String?
        public var result: [Qdrant.SnapshotDescription]?

        public init(usage: Qdrant.API.Collections.Snapshots.Reply.GetCollectionName.Usage? = nil, time: Double? = nil, status: String? = nil, result: [Qdrant.SnapshotDescription]? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var time: Double?
        public var status: String?
        public var result: Qdrant.SnapshotDescription?

        public init(time: Double? = nil, status: String? = nil, result: Qdrant.SnapshotDescription? = nil) {
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Snapshots.Reply.GetCollectionName {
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
