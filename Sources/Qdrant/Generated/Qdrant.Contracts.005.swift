public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Qdrant_Types

extension QdrantContracts.API.Collections.Shards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            var upload: QdrantContracts.API.Collections.Shards.Snapshots.Upload { get }
            var recover: QdrantContracts.API.Collections.Shards.Snapshots.Recover { get }
            func get(collectionName: String, shardId: Int64) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId
            func create(
                collectionName: String,
                shardId: Int64,
                _ query: QdrantContracts.API.Collections.Shards.Snapshots.Request.CreateQuery
            ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply>
            func get(collectionName: String, shardId: Int64, snapshotName: String) async throws(Qdrant.Failure) -> [Byte]
            func delete(
                collectionName: String,
                shardId: Int64,
                snapshotName: String,
                _ query: QdrantContracts.API.Collections.Shards.Snapshots.Request.DeleteQuery
            ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply>
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots: HTTP.Interface {}

extension QdrantContracts.API.Collections.Shards.Snapshots.GetCollectionNameShardId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots"
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots"
        HTTP.Query.form(QdrantContracts.API.Collections.Shards.Snapshots.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply>>, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply.coder), or: Qdrant.Failure.refusal)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.GetCollectionNameShardIdSnapshotName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots"
        \.snapshotName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Qdrant.Failure.refusal)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots"
        \.snapshotName
        HTTP.Query.form(QdrantContracts.API.Collections.Shards.Snapshots.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply>>, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply.coder), or: Qdrant.Failure.refusal)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCollectionNameShardId: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId.Usage?
        public var time: Double?
        public var status: String?
        public var result: [Qdrant.SnapshotDescription]?

        public init(
            usage: QdrantContracts.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId.Usage? = nil,
            time: Double? = nil,
            status: String? = nil,
            result: [Qdrant.SnapshotDescription]? = nil
        ) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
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

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccepted: Hashable, Sendable, JSON.Coded {
        public var time: Double?
        public var status: String?

        public init(time: Double? = nil, status: String? = nil) {
            self.time = time
            self.status = status
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(QdrantContracts.API.Collections.Shards.Snapshots.Reply.Create)
        case accepted(QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateAccepted)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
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

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccepted: Hashable, Sendable, JSON.Coded {
        public var time: Double?
        public var status: String?

        public init(time: Double? = nil, status: String? = nil) {
            self.time = time
            self.status = status
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply {
    public enum DeleteReply: Hashable, Sendable {
        case ok(QdrantContracts.API.Collections.Shards.Snapshots.Reply.Delete)
        case accepted(QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteAccepted)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId.Usage {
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

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.Create.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.Create.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply {
    static var coder: HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.Delete.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.Delete.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
