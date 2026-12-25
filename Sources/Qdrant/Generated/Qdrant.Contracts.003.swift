public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Qdrant_Types

extension QdrantContracts.API.Collections.Shards.Snapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                shardId: Int64,
                _ query: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.Create
            ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply>
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload: HTTP.Interface {}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots/upload"
        HTTP.Query.form(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.self)
        HTTP.Body.multipart(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply>>, Qdrant.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply.coder), or: Qdrant.Failure.refusal)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var priority: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority?
        public var checksum: String?

        public init(wait: Bool? = nil, priority: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority? = nil, checksum: String? = nil) {
            self.wait = wait
            self.priority = priority
            self.checksum = checksum
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var snapshot: HTTP.Body.Multipart.File?

        public init(snapshot: HTTP.Body.Multipart.File? = nil) {
            self.snapshot = snapshot
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply {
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

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.Create)
        case accepted(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateAccepted)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery {
    public enum Priority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noSync = "no_sync"
        case snapshot
        case replica
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(snapshot: files["snapshot"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["snapshot"] = snapshot.map { [$0] }
        return parts
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.Create.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.Create.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
