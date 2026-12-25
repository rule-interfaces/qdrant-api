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

extension Qdrant.API.Collections.Shards.Snapshots {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            func replace(
                collectionName: String,
                shardId: Int64,
                _ query: Qdrant.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery,
                _ request: Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Recover.Reply.Replace
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover: HTTP.Interface {}

extension Qdrant.API.Collections.Shards.Snapshots.Recover.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots/recover"
        HTTP.Query.form(Qdrant.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.self)
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover {
    public enum Request {}
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var location: Qdrant.ShardSnapshotLocation
        public var priority: Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority?
        public var checksum: String?
        public var apiKey: String?

        public init(location: Qdrant.ShardSnapshotLocation, priority: Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority? = nil, checksum: String? = nil, apiKey: String? = nil) {
            self.location = location
            self.priority = priority
            self.checksum = checksum
            self.apiKey = apiKey
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover {
    public enum Reply {}
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover.Reply {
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

extension Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case noSync
        case snapshot
        case replica
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "no_sync": .noSync
                case "snapshot": .snapshot
                case "replica": .replica
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .noSync: "no_sync"
            case .snapshot: "snapshot"
            case .replica: "replica"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("no_sync"), .string("snapshot"), .string("replica")].contains(json) {
                        return .choice(try Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
