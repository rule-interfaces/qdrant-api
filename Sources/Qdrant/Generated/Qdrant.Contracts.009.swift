public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Qdrant_Types

extension QdrantContracts.API.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exists: Exists.Interface, Sendable {
        public protocol Interface {
            func get(collectionName: String) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Exists.Reply.Get
        }
    }
}

extension QdrantContracts.API.Collections.Exists: HTTP.Interface {}

extension QdrantContracts.API.Collections.Exists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "exists"
    }
}

extension QdrantContracts.API.Collections.Exists {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Exists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Exists.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionExistence?

        public init(usage: QdrantContracts.API.Collections.Exists.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionExistence? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Exists.Reply.Get.Usage {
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

extension QdrantContracts.API.Collections.Exists.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
