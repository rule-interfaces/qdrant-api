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
    public struct Shards: Shards.Interface, Sendable {
        public protocol Interface {
            var delete: QdrantContracts.API.Collections.Shards.Delete { get }
            var snapshot: QdrantContracts.API.Collections.Shards.Snapshot { get }
            var snapshots: QdrantContracts.API.Collections.Shards.Snapshots { get }
            func get(collectionName: String) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Get
            func replace(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Shards.Request.ReplaceQuery,
                _ request: QdrantContracts.API.Collections.Shards.Request.Replace
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Replace
        }
    }
}

extension QdrantContracts.API.Collections.Shards: HTTP.Interface {}

extension QdrantContracts.API.Collections.Shards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "shards"
    }
}

extension QdrantContracts.API.Collections.Shards.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "shards"
        HTTP.Query.form(QdrantContracts.API.Collections.Shards.Request.ReplaceQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Shards.Request.Replace.self)
    }
}

extension QdrantContracts.API.Collections.Shards {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Shards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.ShardKey
        public var shardsNumber: UInt32?
        public var replicationFactor: UInt32?
        public var placement: [UInt64]?
        public var initialState: QdrantContracts.API.Collections.Shards.Request.Replace.InitialState?

        public init(
            shardKey: Qdrant.ShardKey,
            shardsNumber: UInt32? = nil,
            replicationFactor: UInt32? = nil,
            placement: [UInt64]? = nil,
            initialState: QdrantContracts.API.Collections.Shards.Request.Replace.InitialState? = nil
        ) {
            self.shardKey = shardKey
            self.shardsNumber = shardsNumber
            self.replicationFactor = replicationFactor
            self.placement = placement
            self.initialState = initialState
        }
    }
}

extension QdrantContracts.API.Collections.Shards {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Shards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Shards.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.ShardKeysResponse?

        public init(usage: QdrantContracts.API.Collections.Shards.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.ShardKeysResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Shards.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Collections.Shards.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Reply.Get.Usage {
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

extension QdrantContracts.API.Collections.Shards.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Shards.Request.Replace.InitialState.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Dead": .dead
            case "Partial": .partial
            case "Initializing": .initializing
            case "Listener": .listener
            case "PartialSnapshot": .partialSnapshot
            case "Recovery": .recovery
            case "Resharding": .resharding
            case "ReshardingScaleDown": .reshardingScaleDown
            case "ActiveRead": .activeRead
            case "ManualRecovery": .manualRecovery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .dead: "Dead"
        case .partial: "Partial"
        case .initializing: "Initializing"
        case .listener: "Listener"
        case .partialSnapshot: "PartialSnapshot"
        case .recovery: "Recovery"
        case .resharding: "Resharding"
        case .reshardingScaleDown: "ReshardingScaleDown"
        case .activeRead: "ActiveRead"
        case .manualRecovery: "ManualRecovery"
        case .other(let value): value
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Request.Replace.InitialState {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("Active"),
                        .string("Dead"),
                        .string("Partial"),
                        .string("Initializing"),
                        .string("Listener"),
                        .string("PartialSnapshot"),
                        .string("Recovery"),
                        .string("Resharding"),
                        .string("ReshardingScaleDown"),
                        .string("ActiveRead"),
                        .string("ManualRecovery"),
                    ].contains(json)
                {
                    return .choice(try QdrantContracts.API.Collections.Shards.Request.Replace.InitialState.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try QdrantContracts.API.Collections.Shards.Request.Replace.InitialState.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Shards.Request.Replace.InitialState {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case dead
        case partial
        case initializing
        case listener
        case partialSnapshot
        case recovery
        case resharding
        case reshardingScaleDown
        case activeRead
        case manualRecovery
        case other(String)
    }
}

extension QdrantContracts.API.Collections.Shards.Request.Replace {
    public enum InitialState: Hashable, Sendable, JSON.Coded {
        indirect case choice(QdrantContracts.API.Collections.Shards.Request.Replace.InitialState.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Shards.Reply.Replace.Usage {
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

extension QdrantContracts.API.Collections.Shards.Reply.Replace {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
