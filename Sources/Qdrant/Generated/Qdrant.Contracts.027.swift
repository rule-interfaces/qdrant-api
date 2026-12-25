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
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var batch: QdrantContracts.API.Collections.Points.Query.Batch { get }
            var groups: QdrantContracts.API.Collections.Points.Query.Groups { get }
            func create(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Query.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Points.Query.Request.Create
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Reply.Create
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query: HTTP.Interface {}

extension QdrantContracts.API.Collections.Points.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/query"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Points.Query.Request.Create.self)
    }
}

extension QdrantContracts.API.Collections.Points.Query {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Points.Query.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shardKey: QdrantContracts.API.Collections.Points.Query.Request.Create.ShardKey?
        public var prefetch: QdrantContracts.API.Collections.Points.Query.Request.Create.Prefetch?
        public var query: QdrantContracts.API.Collections.Points.Query.Request.Create.Query?
        public var using: String?
        public var filter: QdrantContracts.API.Collections.Points.Query.Request.Create.Filter?
        public var params: QdrantContracts.API.Collections.Points.Query.Request.Create.Params?
        public var scoreThreshold: Double?
        public var limit: UInt?
        public var offset: UInt?
        public var withVector: QdrantContracts.API.Collections.Points.Query.Request.Create.WithVector?
        public var withPayload: QdrantContracts.API.Collections.Points.Query.Request.Create.WithPayload?
        public var lookupFrom: QdrantContracts.API.Collections.Points.Query.Request.Create.LookupFrom?
        public var withPrefetchScores: QdrantContracts.API.Collections.Points.Query.Request.Create.WithPrefetchScores?

        public init(
            shardKey: QdrantContracts.API.Collections.Points.Query.Request.Create.ShardKey? = nil,
            prefetch: QdrantContracts.API.Collections.Points.Query.Request.Create.Prefetch? = nil,
            query: QdrantContracts.API.Collections.Points.Query.Request.Create.Query? = nil,
            using: String? = nil,
            filter: QdrantContracts.API.Collections.Points.Query.Request.Create.Filter? = nil,
            params: QdrantContracts.API.Collections.Points.Query.Request.Create.Params? = nil,
            scoreThreshold: Double? = nil,
            limit: UInt? = nil,
            offset: UInt? = nil,
            withVector: QdrantContracts.API.Collections.Points.Query.Request.Create.WithVector? = nil,
            withPayload: QdrantContracts.API.Collections.Points.Query.Request.Create.WithPayload? = nil,
            lookupFrom: QdrantContracts.API.Collections.Points.Query.Request.Create.LookupFrom? = nil,
            withPrefetchScores: QdrantContracts.API.Collections.Points.Query.Request.Create.WithPrefetchScores? = nil
        ) {
            self.shardKey = shardKey
            self.prefetch = prefetch
            self.query = query
            self.using = using
            self.filter = filter
            self.params = params
            self.scoreThreshold = scoreThreshold
            self.limit = limit
            self.offset = offset
            self.withVector = withVector
            self.withPayload = withPayload
            self.lookupFrom = lookupFrom
            self.withPrefetchScores = withPrefetchScores
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Points.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Query.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.QueryResponse?

        public init(usage: QdrantContracts.API.Collections.Points.Query.Reply.Create.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.QueryResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt.fields, node) { return .integer(value) }
                if let value = Qdrant.read(QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt.fields.serialize(value, into: &node)
                case .choice(let value): try QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case majority
        case quorum
        case all
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.CreateQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(UInt)
        case choice(QdrantContracts.API.Collections.Points.Query.Request.CreateQuery.Consistency.Choice)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create.ShardKey {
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

extension QdrantContracts.API.Collections.Points.Query.Request.Create.Prefetch {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .prefetch(try Qdrant.Prefetch.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Qdrant.Prefetch.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prefetch(let value): try Qdrant.Prefetch.coder.json(value)
                case .list(let value): try JSON.Array(Qdrant.Prefetch.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create.Query {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .queryInterface(try Qdrant.QueryInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryInterface(let value): try Qdrant.QueryInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create.Filter {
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

extension QdrantContracts.API.Collections.Points.Query.Request.Create.Params {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .searchParams(try Qdrant.SearchParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchParams(let value): try Qdrant.SearchParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create.WithVector {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withVector(try Qdrant.WithVector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withVector(let value): try Qdrant.WithVector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create.WithPayload {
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

extension QdrantContracts.API.Collections.Points.Query.Request.Create.LookupFrom {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["collection"]) { return .lookupLocation(try Qdrant.LookupLocation.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .lookupLocation(let value): try Qdrant.LookupLocation.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create.WithPrefetchScores {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withPrefetchScores(try Bool.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withPrefetchScores(let value): try Bool.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum Prefetch: Hashable, Sendable, JSON.Coded {
        indirect case prefetch(Qdrant.Prefetch)
        indirect case list([Qdrant.Prefetch])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case queryInterface(Qdrant.QueryInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case searchParams(Qdrant.SearchParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum WithVector: Hashable, Sendable, JSON.Coded {
        indirect case withVector(Qdrant.WithVector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum WithPayload: Hashable, Sendable, JSON.Coded {
        indirect case withPayloadInterface(Qdrant.WithPayloadInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum LookupFrom: Hashable, Sendable, JSON.Coded {
        indirect case lookupLocation(Qdrant.LookupLocation)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Request.Create {
    public enum WithPrefetchScores: Hashable, Sendable, JSON.Coded {
        indirect case withPrefetchScores(Bool)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Query.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Points.Query.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
