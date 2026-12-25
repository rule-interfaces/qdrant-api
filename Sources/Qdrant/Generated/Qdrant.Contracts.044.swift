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

extension QdrantContracts.API.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Peer: Peer.Interface, Sendable {
        public protocol Interface {
            func delete(peerId: Int64, _ query: QdrantContracts.API.Cluster.Peer.Request.DeleteQuery) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Peer.Reply.Delete
        }
    }
}

extension QdrantContracts.API.Cluster.Peer: HTTP.Interface {}

extension QdrantContracts.API.Cluster.Peer.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "cluster/peer"
        \.peerId
        HTTP.Query.form(QdrantContracts.API.Cluster.Peer.Request.DeleteQuery.self)
    }
}

extension QdrantContracts.API.Cluster.Peer {
    public enum Request {}
}

extension QdrantContracts.API.Cluster.Peer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?
        public var force: Bool?

        public init(timeout: Int64? = nil, force: Bool? = nil) {
            self.timeout = timeout
            self.force = force
        }
    }
}

extension QdrantContracts.API.Cluster.Peer {
    public enum Reply {}
}

extension QdrantContracts.API.Cluster.Peer.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Cluster.Peer.Reply.Delete.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Cluster.Peer.Reply.Delete.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Cluster.Peer.Reply.Delete.Usage {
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

extension QdrantContracts.API.Cluster.Peer.Reply.Delete {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
