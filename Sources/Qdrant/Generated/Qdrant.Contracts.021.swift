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

extension QdrantContracts.API.Collections.Points {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payload: Payload.Interface, Sendable {
        public protocol Interface {
            var delete: QdrantContracts.API.Collections.Points.Payload.Delete { get }
            var clear: QdrantContracts.API.Collections.Points.Payload.Clear { get }
            func create(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Points.Payload.Request.Create
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Reply.Create
            func replace(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery,
                _ request: QdrantContracts.API.Collections.Points.Payload.Request.Replace
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Reply.Replace
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload: HTTP.Interface {}

extension QdrantContracts.API.Collections.Points.Payload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/payload"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Points.Payload.Request.Create.self)
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "points/payload"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Points.Payload.Request.Replace.self)
    }
}

extension QdrantContracts.API.Collections.Points.Payload {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Points.Payload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var payload: JSON
        public var points: [Qdrant.ExtendedPointId]?
        public var filter: QdrantContracts.API.Collections.Points.Payload.Request.Create.Filter?
        public var shardKey: QdrantContracts.API.Collections.Points.Payload.Request.Create.ShardKey?
        public var key: String?

        public init(
            payload: JSON,
            points: [Qdrant.ExtendedPointId]? = nil,
            filter: QdrantContracts.API.Collections.Points.Payload.Request.Create.Filter? = nil,
            shardKey: QdrantContracts.API.Collections.Points.Payload.Request.Create.ShardKey? = nil,
            key: String? = nil
        ) {
            self.payload = payload
            self.points = points
            self.filter = filter
            self.shardKey = shardKey
            self.key = key
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var payload: JSON
        public var points: [Qdrant.ExtendedPointId]?
        public var filter: QdrantContracts.API.Collections.Points.Payload.Request.Replace.Filter?
        public var shardKey: QdrantContracts.API.Collections.Points.Payload.Request.Replace.ShardKey?
        public var key: String?

        public init(
            payload: JSON,
            points: [Qdrant.ExtendedPointId]? = nil,
            filter: QdrantContracts.API.Collections.Points.Payload.Request.Replace.Filter? = nil,
            shardKey: QdrantContracts.API.Collections.Points.Payload.Request.Replace.ShardKey? = nil,
            key: String? = nil
        ) {
            self.payload = payload
            self.points = points
            self.filter = filter
            self.shardKey = shardKey
            self.key = key
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Points.Payload.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Payload.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.UpdateResult?

        public init(usage: QdrantContracts.API.Collections.Points.Payload.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.UpdateResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Payload.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.UpdateResult?

        public init(usage: QdrantContracts.API.Collections.Points.Payload.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.UpdateResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery.Ordering {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.CreateQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case weak
        case medium
        case strong
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.Create.Filter {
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

extension QdrantContracts.API.Collections.Points.Payload.Request.Create.ShardKey {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKeySelector(try Qdrant.ShardKeySelector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKeySelector(let value): try Qdrant.ShardKeySelector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.Create {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.Create {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Points.Payload.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery.Ordering {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.ReplaceQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case weak
        case medium
        case strong
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.Replace.Filter {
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

extension QdrantContracts.API.Collections.Points.Payload.Request.Replace.ShardKey {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKeySelector(try Qdrant.ShardKeySelector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKeySelector(let value): try Qdrant.ShardKeySelector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.Replace {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Request.Replace {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Payload.Reply.Replace.Usage {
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

extension QdrantContracts.API.Collections.Points.Payload.Reply.Replace {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
