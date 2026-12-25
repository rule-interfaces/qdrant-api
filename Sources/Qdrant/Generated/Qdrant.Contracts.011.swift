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

extension QdrantContracts.API.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cluster: Cluster.Interface, Sendable {
        public protocol Interface {
            func get(collectionName: String) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Cluster.Reply.Get
            func create(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Cluster.Request.CreateQuery,
                _ request: Qdrant.ClusterOperations
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Cluster.Reply.Create
        }
    }
}

extension QdrantContracts.API.Collections.Cluster: HTTP.Interface {}

extension QdrantContracts.API.Collections.Cluster.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "cluster"
    }
}

extension QdrantContracts.API.Collections.Cluster.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "cluster"
        HTTP.Query.form(QdrantContracts.API.Collections.Cluster.Request.CreateQuery.self)
        HTTP.Body.json(Qdrant.ClusterOperations.self)
    }
}

extension QdrantContracts.API.Collections.Cluster {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Cluster.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Cluster {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Cluster.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Cluster.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionClusterInfo?

        public init(usage: QdrantContracts.API.Collections.Cluster.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionClusterInfo? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Cluster.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Cluster.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Collections.Cluster.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Cluster.Reply.Get.Usage {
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

extension QdrantContracts.API.Collections.Cluster.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Cluster.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Cluster.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
