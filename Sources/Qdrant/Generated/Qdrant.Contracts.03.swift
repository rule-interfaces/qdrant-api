public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Qdrant.API.Collections.Shards.Snapshots {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                shardId: Int64,
                _ query: Qdrant.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Shards.Snapshots.Upload.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Upload.Reply.Create
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Upload: HTTP.Interface {}

extension Qdrant.API.Collections.Shards.Snapshots.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshots/upload"
        HTTP.Query.form(Qdrant.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.self)
        HTTP.Body.multipart(Qdrant.API.Collections.Shards.Snapshots.Upload.Request.Create.self)
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Upload {
    public enum Request {}
}

extension Qdrant.API.Collections.Shards.Snapshots.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var priority: Qdrant.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority?
        public var checksum: String?

        public init(wait: Bool? = nil, priority: Qdrant.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority? = nil, checksum: String? = nil) {
            self.wait = wait
            self.priority = priority
            self.checksum = checksum
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var snapshot: HTTP.Body.Multipart.File?

        public init(snapshot: HTTP.Body.Multipart.File? = nil) {
            self.snapshot = snapshot
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(snapshot: files["snapshot"]?.first)
        }

        public var values: Values { .init() }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["snapshot"] = snapshot.map { [$0] }
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {

            public init() {
            }
        }
    }
}

extension Qdrant.API.Collections.Shards.Snapshots.Upload {
    public enum Reply {}
}

extension Qdrant.API.Collections.Shards.Snapshots.Upload.Reply {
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

extension Qdrant.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery {
    public enum Priority: String, Hashable, Sendable, Form.Coded {
        case noSync = "no_sync"
        case snapshot
        case replica
    }
}
