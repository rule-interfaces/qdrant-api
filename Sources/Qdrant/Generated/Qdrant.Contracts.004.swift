public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Qdrant_Types

extension QdrantContracts.API.Collections.Shards.Snapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            func replace(
                collectionName: String,
                shardId: Int64,
                _ query: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery,
                _ request: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace
            ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply>
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover: HTTP.Interface {}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots/recover"
        HTTP.Query.form(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply>>, Qdrant.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply.coder), or: Qdrant.Failure.refusal)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var location: Qdrant.ShardSnapshotLocation
        public var priority: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority?
        public var checksum: String?
        public var apiKey: String?

        public init(
            location: Qdrant.ShardSnapshotLocation,
            priority: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority? = nil,
            checksum: String? = nil,
            apiKey: String? = nil
        ) {
            self.location = location
            self.priority = priority
            self.checksum = checksum
            self.apiKey = apiKey
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccepted: Hashable, Sendable, JSON.Coded {
        public var time: Double?
        public var status: String?

        public init(time: Double? = nil, status: String? = nil) {
            self.time = time
            self.status = status
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply {
    public enum ReplaceReply: Hashable, Sendable {
        case ok(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.Replace)
        case accepted(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceAccepted)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_sync": .noSync
            case "snapshot": .snapshot
            case "replica": .replica
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noSync: "no_sync"
        case .snapshot: "snapshot"
        case .replica: "replica"
        case .other(let value): value
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("no_sync"), .string("snapshot"), .string("replica")].contains(json) {
                    return .choice(try QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noSync
        case snapshot
        case replica
        case other(String)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case choice(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply {
    static var coder: HTTP.Reply.Cases<QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.Replace.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.Replace.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
