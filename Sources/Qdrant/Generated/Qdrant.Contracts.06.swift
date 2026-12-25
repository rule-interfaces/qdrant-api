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

extension Qdrant.API.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shards: Shards.Interface, Sendable {
        public protocol Interface {
            var delete: Qdrant.API.Collections.Shards.Delete { get }
            var snapshot: Qdrant.API.Collections.Shards.Snapshot { get }
            var snapshots: Qdrant.API.Collections.Shards.Snapshots { get }
            func get(collectionName: String) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Reply.Get
            func replace(
                collectionName: String,
                _ query: Qdrant.API.Collections.Shards.Request.ReplaceQuery,
                _ request: Qdrant.API.Collections.Shards.Request.Replace
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Reply.Replace
        }
    }
}

extension Qdrant.API.Collections.Shards: HTTP.Interface {}

extension Qdrant.API.Collections.Shards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "shards"
    }
}

extension Qdrant.API.Collections.Shards.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "shards"
        HTTP.Query.form(Qdrant.API.Collections.Shards.Request.ReplaceQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Shards.Request.Replace.self)
    }
}

extension Qdrant.API.Collections.Shards {
    public enum Request {}
}

extension Qdrant.API.Collections.Shards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Shards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.ShardKey
        public var shardsNumber: Int64?
        public var replicationFactor: Int64?
        public var placement: [Int64]?
        public var initialState: Qdrant.API.Collections.Shards.Request.Replace.InitialState?

        public init(
            shardKey: Qdrant.ShardKey,
            shardsNumber: Int64? = nil,
            replicationFactor: Int64? = nil,
            placement: [Int64]? = nil,
            initialState: Qdrant.API.Collections.Shards.Request.Replace.InitialState? = nil
        ) {
            self.shardKey = shardKey
            self.shardsNumber = shardsNumber
            self.replicationFactor = replicationFactor
            self.placement = placement
            self.initialState = initialState
        }
    }
}

extension Qdrant.API.Collections.Shards {
    public enum Reply {}
}

extension Qdrant.API.Collections.Shards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Shards.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.ShardKeysResponse?

        public init(usage: Qdrant.API.Collections.Shards.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.ShardKeysResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Shards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Shards.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: Qdrant.API.Collections.Shards.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Shards.Reply.Get {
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

extension Qdrant.API.Collections.Shards.Request.Replace.InitialState {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}

extension Qdrant.API.Collections.Shards.Request.Replace {
    public enum InitialState: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.API.Collections.Shards.Request.Replace.InitialState.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString
                        && [
                            .string("Active"), .string("Dead"), .string("Partial"), .string("Initializing"), .string("Listener"), .string("PartialSnapshot"), .string("Recovery"),
                            .string("Resharding"), .string("ReshardingScaleDown"), .string("ActiveRead"), .string("ManualRecovery"),
                        ].contains(json)
                    {
                        return .choice(try Qdrant.API.Collections.Shards.Request.Replace.InitialState.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.API.Collections.Shards.Request.Replace.InitialState.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Shards.Reply.Replace {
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
