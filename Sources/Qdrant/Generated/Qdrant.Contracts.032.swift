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

extension QdrantContracts.API.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Points: Points.Interface, Sendable {
        public protocol Interface {
            var delete: QdrantContracts.API.Collections.Points.Delete { get }
            var vectors: QdrantContracts.API.Collections.Points.Vectors { get }
            var payload: QdrantContracts.API.Collections.Points.Payload { get }
            var batch: QdrantContracts.API.Collections.Points.Batch { get }
            var scroll: QdrantContracts.API.Collections.Points.Scroll { get }
            var count: QdrantContracts.API.Collections.Points.Count { get }
            var query: QdrantContracts.API.Collections.Points.Query { get }
            var search: QdrantContracts.API.Collections.Points.Search { get }
            func get(
                collectionName: String,
                id: String,
                _ query: QdrantContracts.API.Collections.Points.Request.GetQuery
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Get
            func create(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Points.Request.Create
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Create
            func replace(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Request.ReplaceQuery,
                _ request: Qdrant.PointInsertOperations
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Reply.Replace
        }
    }
}

extension QdrantContracts.API.Collections.Points: HTTP.Interface {}

extension QdrantContracts.API.Collections.Points.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "points"
        \.id
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Request.GetQuery.self)
    }
}

extension QdrantContracts.API.Collections.Points.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Request.CreateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Points.Request.Create.self)
    }
}

extension QdrantContracts.API.Collections.Points.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "points"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Request.ReplaceQuery.self)
        HTTP.Body.json(Qdrant.PointInsertOperations.self)
    }
}

extension QdrantContracts.API.Collections.Points {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Points.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var consistency: QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [Qdrant.ExtendedPointId]
        public var shardKey: QdrantContracts.API.Collections.Points.Request.Create.ShardKey?
        public var withPayload: QdrantContracts.API.Collections.Points.Request.Create.WithPayload?
        public var withVector: Qdrant.WithVector?

        public init(
            ids: [Qdrant.ExtendedPointId],
            shardKey: QdrantContracts.API.Collections.Points.Request.Create.ShardKey? = nil,
            withPayload: QdrantContracts.API.Collections.Points.Request.Create.WithPayload? = nil,
            withVector: Qdrant.WithVector? = nil
        ) {
            self.ids = ids
            self.shardKey = shardKey
            self.withPayload = withPayload
            self.withVector = withVector
        }
    }
}

extension QdrantContracts.API.Collections.Points.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: QdrantContracts.API.Collections.Points.Request.ReplaceQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: QdrantContracts.API.Collections.Points.Request.ReplaceQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Points.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.Record?

        public init(usage: QdrantContracts.API.Collections.Points.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.Record? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: [Qdrant.Record]?

        public init(usage: QdrantContracts.API.Collections.Points.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: [Qdrant.Record]? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.UpdateResult?

        public init(usage: QdrantContracts.API.Collections.Points.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.UpdateResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency.Choice {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt.fields, node) { return .integer(value) }
                if let value = Qdrant.read(QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt.fields.serialize(value, into: &node)
                case .choice(let value): try QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case majority
        case quorum
        case all
    }
}

extension QdrantContracts.API.Collections.Points.Request.GetQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(UInt)
        case choice(QdrantContracts.API.Collections.Points.Request.GetQuery.Consistency.Choice)
    }
}

extension QdrantContracts.API.Collections.Points.Reply.Get.Usage {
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

extension QdrantContracts.API.Collections.Points.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency.Choice {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt.fields, node) { return .integer(value) }
                if let value = Qdrant.read(QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt.fields.serialize(value, into: &node)
                case .choice(let value): try QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case majority
        case quorum
        case all
    }
}

extension QdrantContracts.API.Collections.Points.Request.CreateQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(UInt)
        case choice(QdrantContracts.API.Collections.Points.Request.CreateQuery.Consistency.Choice)
    }
}

extension QdrantContracts.API.Collections.Points.Request.Create.ShardKey {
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

extension QdrantContracts.API.Collections.Points.Request.Create.WithPayload {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withPayloadInterface(try Qdrant.WithPayloadInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withPayloadInterface(let value): try Qdrant.WithPayloadInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Request.Create {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Request.Create {
    public enum WithPayload: Hashable, Sendable, JSON.Coded {
        indirect case withPayloadInterface(Qdrant.WithPayloadInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Points.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Request.ReplaceQuery.Ordering {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Request.ReplaceQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case weak
        case medium
        case strong
    }
}

extension QdrantContracts.API.Collections.Points.Reply.Replace.Usage {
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

extension QdrantContracts.API.Collections.Points.Reply.Replace {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
