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

extension Qdrant.API.Collections.Points {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scroll: Scroll.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                _ query: Qdrant.API.Collections.Points.Scroll.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Points.Scroll.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Scroll.Reply.Create
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll: HTTP.Interface {}

extension Qdrant.API.Collections.Points.Scroll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/scroll"
        HTTP.Query.form(Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Points.Scroll.Request.Create.self)
    }
}

extension Qdrant.API.Collections.Points.Scroll {
    public enum Request {}
}

extension Qdrant.API.Collections.Points.Scroll.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.API.Collections.Points.Scroll.Request.Create.ShardKey?
        public var offset: Qdrant.API.Collections.Points.Scroll.Request.Create.Offset?
        public var limit: Int64?
        public var filter: Qdrant.API.Collections.Points.Scroll.Request.Create.Filter?
        public var withPayload: Qdrant.API.Collections.Points.Scroll.Request.Create.WithPayload?
        public var withVector: Qdrant.WithVector?
        public var orderBy: Qdrant.API.Collections.Points.Scroll.Request.Create.OrderBy?

        public init(
            shardKey: Qdrant.API.Collections.Points.Scroll.Request.Create.ShardKey? = nil,
            offset: Qdrant.API.Collections.Points.Scroll.Request.Create.Offset? = nil,
            limit: Int64? = nil,
            filter: Qdrant.API.Collections.Points.Scroll.Request.Create.Filter? = nil,
            withPayload: Qdrant.API.Collections.Points.Scroll.Request.Create.WithPayload? = nil,
            withVector: Qdrant.WithVector? = nil,
            orderBy: Qdrant.API.Collections.Points.Scroll.Request.Create.OrderBy? = nil
        ) {
            self.shardKey = shardKey
            self.offset = offset
            self.limit = limit
            self.filter = filter
            self.withPayload = withPayload
            self.withVector = withVector
            self.orderBy = orderBy
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll {
    public enum Reply {}
}

extension Qdrant.API.Collections.Points.Scroll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Points.Scroll.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.ScrollResult?

        public init(usage: Qdrant.API.Collections.Points.Scroll.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.ScrollResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case majority
        case quorum
        case all
    }
}

extension Qdrant.API.Collections.Points.Scroll.Request.CreateQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.Consistency.Choice)
        public static var fields: Qdrant.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = Qdrant.read(Int64.fields, node) { return .integer(value) }
                    if let value = Qdrant.read(Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.Consistency.Choice.fields, node) { return .choice(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .integer(let value): try Int64.fields.serialize(value, into: &node)
                    case .choice(let value): try Qdrant.API.Collections.Points.Scroll.Request.CreateQuery.Consistency.Choice.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll.Request.Create {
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

extension Qdrant.API.Collections.Points.Scroll.Request.Create {
    public enum Offset: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ExtendedPointId)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.ExtendedPointId.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ExtendedPointId.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll.Request.Create {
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

extension Qdrant.API.Collections.Points.Scroll.Request.Create {
    public enum WithPayload: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.WithPayloadInterface)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.WithPayloadInterface.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.WithPayloadInterface.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll.Request.Create {
    public enum OrderBy: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.OrderByInterface)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.OrderByInterface.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.OrderByInterface.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Points.Scroll.Reply.Create {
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
