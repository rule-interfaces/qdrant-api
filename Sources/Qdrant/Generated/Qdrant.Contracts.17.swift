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

extension Qdrant.API.Collections.Points.Vectors {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                _ query: Qdrant.API.Collections.Points.Vectors.Delete.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Points.Vectors.Delete.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Vectors.Delete.Reply.Create
        }
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete: HTTP.Interface {}

extension Qdrant.API.Collections.Points.Vectors.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/vectors/delete"
        HTTP.Query.form(Qdrant.API.Collections.Points.Vectors.Delete.Request.CreateQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Points.Vectors.Delete.Request.Create.self)
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete {
    public enum Request {}
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: Qdrant.API.Collections.Points.Vectors.Delete.Request.CreateQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: Qdrant.API.Collections.Points.Vectors.Delete.Request.CreateQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var vector: [String]
        public var points: [Qdrant.ExtendedPointId]?
        public var filter: Qdrant.API.Collections.Points.Vectors.Delete.Request.Create.Filter?
        public var shardKey: Qdrant.API.Collections.Points.Vectors.Delete.Request.Create.ShardKey?

        public init(
            vector: [String],
            points: [Qdrant.ExtendedPointId]? = nil,
            filter: Qdrant.API.Collections.Points.Vectors.Delete.Request.Create.Filter? = nil,
            shardKey: Qdrant.API.Collections.Points.Vectors.Delete.Request.Create.ShardKey? = nil
        ) {
            self.vector = vector
            self.points = points
            self.filter = filter
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete {
    public enum Reply {}
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Points.Vectors.Delete.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.UpdateResult?

        public init(usage: Qdrant.API.Collections.Points.Vectors.Delete.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.UpdateResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Request.CreateQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded {
        case weak
        case medium
        case strong
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Request.Create {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .filter(try Qdrant.Filter.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .filter(let value): try Qdrant.Filter.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Request.Create {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ShardKeySelector)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.ShardKeySelector.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ShardKeySelector.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Vectors.Delete.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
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
}
