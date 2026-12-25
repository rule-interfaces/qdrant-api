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
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: QdrantContracts.API.Collections.Aliases.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Aliases.Request.Create
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Aliases.Reply.Create
            func get(collectionName: String) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Aliases.Reply.Get
        }
    }
}

extension QdrantContracts.API.Collections.Aliases: HTTP.Interface {}

extension QdrantContracts.API.Collections.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections/aliases"
        HTTP.Query.form(QdrantContracts.API.Collections.Aliases.Request.CreateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Aliases.Request.Create.self)
    }
}

extension QdrantContracts.API.Collections.Aliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "aliases"
    }
}

extension QdrantContracts.API.Collections.Aliases {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: [Qdrant.AliasOperations]

        public init(actions: [Qdrant.AliasOperations]) {
            self.actions = actions
        }
    }
}

extension QdrantContracts.API.Collections.Aliases {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Aliases.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Collections.Aliases.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Aliases.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionsAliasesResponse?

        public init(usage: QdrantContracts.API.Collections.Aliases.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionsAliasesResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Aliases.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Aliases.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Aliases.Reply.Get.Usage {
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

extension QdrantContracts.API.Collections.Aliases.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
