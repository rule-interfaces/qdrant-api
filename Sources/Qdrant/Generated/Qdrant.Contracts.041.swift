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

extension QdrantContracts.API.Cluster.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharedIndexing: SharedIndexing.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Get
            func replace(
                _ query: QdrantContracts.API.Cluster.Settings.SharedIndexing.Request.ReplaceQuery,
                _ request: QdrantContracts.API.Cluster.Settings.SharedIndexing.Request.Replace
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Replace
        }
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing: HTTP.Interface {}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "cluster/settings/shared_indexing"
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "cluster/settings/shared_indexing"
        HTTP.Query.form(QdrantContracts.API.Cluster.Settings.SharedIndexing.Request.ReplaceQuery.self)
        HTTP.Body.json(QdrantContracts.API.Cluster.Settings.SharedIndexing.Request.Replace.self)
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing {
    public enum Request {}
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing {
    public enum Reply {}
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.SharedIndexingStatus?

        public init(usage: QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.SharedIndexingStatus? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Get.Usage {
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

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Replace.Usage {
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

extension QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Replace {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
