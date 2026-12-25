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

extension QdrantContracts.API.Collections.Points.Search.Matrix {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offsets: Offsets.Interface, Sendable {
        public protocol Interface {
            func create(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery,
                _ request: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create
        }
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets: HTTP.Interface {}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "points/search/matrix/offsets"
        HTTP.Query.form(QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.self)
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistency: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shardKey: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.ShardKey?
        public var filter: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.Filter?
        public var sample: UInt?
        public var limit: UInt?
        public var using: String?

        public init(
            shardKey: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.ShardKey? = nil,
            filter: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.Filter? = nil,
            sample: UInt? = nil,
            limit: UInt? = nil,
            using: String? = nil
        ) {
            self.shardKey = shardKey
            self.filter = filter
            self.sample = sample
            self.limit = limit
            self.using = using
        }
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.SearchMatrixOffsetsResponse?

        public init(
            usage: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create.Usage? = nil,
            time: Double? = nil,
            status: String? = nil,
            result: Qdrant.SearchMatrixOffsetsResponse? = nil
        ) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency.Choice {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt.fields, node) { return .integer(value) }
                if let value = Qdrant.read(QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt.fields.serialize(value, into: &node)
                case .choice(let value): try QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case majority
        case quorum
        case all
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(UInt)
        case choice(QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery.Consistency.Choice)
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.ShardKey {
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

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create.Filter {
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

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create.Usage {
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

extension QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
