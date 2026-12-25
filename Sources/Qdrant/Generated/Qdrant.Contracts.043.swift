public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Qdrant_Types

extension QdrantContracts.API.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Recover.Reply.Create
        }
    }
}

extension QdrantContracts.API.Cluster.Recover: HTTP.Interface {}

extension QdrantContracts.API.Cluster.Recover.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cluster/recover"
    }
}

extension QdrantContracts.API.Cluster.Recover {
    public enum Reply {}
}

extension QdrantContracts.API.Cluster.Recover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Cluster.Recover.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Cluster.Recover.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Cluster.Recover.Reply.Create.Usage {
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

extension QdrantContracts.API.Cluster.Recover.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
