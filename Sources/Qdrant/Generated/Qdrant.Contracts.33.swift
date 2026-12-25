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

extension Qdrant.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var shards: Qdrant.API.Collections.Shards { get }
            var aliases: Qdrant.API.Collections.Aliases { get }
            var index: Qdrant.API.Collections.Index { get }
            var exists: Qdrant.API.Collections.Exists { get }
            var vectors: Qdrant.API.Collections.Vectors { get }
            var cluster: Qdrant.API.Collections.Cluster { get }
            var optimizations: Qdrant.API.Collections.Optimizations { get }
            var snapshots: Qdrant.API.Collections.Snapshots { get }
            var points: Qdrant.API.Collections.Points { get }
            func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Get
            func get(collectionName: String) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.GetCollectionName
            func replace(
                collectionName: String,
                _ query: Qdrant.API.Collections.Request.ReplaceQuery,
                _ request: Qdrant.API.Collections.Request.Replace
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Replace
            func update(
                collectionName: String,
                _ query: Qdrant.API.Collections.Request.UpdateQuery,
                _ request: Qdrant.API.Collections.Request.Update
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Update
            func delete(collectionName: String, _ query: Qdrant.API.Collections.Request.DeleteQuery) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Delete
            func facet(
                collectionName: String,
                _ query: Qdrant.API.Collections.Request.FacetQuery,
                _ request: Qdrant.API.Collections.Request.Facet
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Facet
        }
    }
}

extension Qdrant.API.Collections: HTTP.Interface {}

extension Qdrant.API.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
    }
}

extension Qdrant.API.Collections.GetCollectionName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
    }
}

extension Qdrant.API.Collections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        HTTP.Query.form(Qdrant.API.Collections.Request.ReplaceQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Request.Replace.self)
    }
}

extension Qdrant.API.Collections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "collections"
        \.collectionName
        HTTP.Query.form(Qdrant.API.Collections.Request.UpdateQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Request.Update.self)
    }
}

extension Qdrant.API.Collections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "collections"
        \.collectionName
        HTTP.Query.form(Qdrant.API.Collections.Request.DeleteQuery.self)
    }
}

extension Qdrant.API.Collections.Facet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "facet"
        HTTP.Query.form(Qdrant.API.Collections.Request.FacetQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Request.Facet.self)
    }
}

extension Qdrant.API.Collections {
    public enum Request {}
}

extension Qdrant.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var vectors: Qdrant.VectorsConfig?
        public var shardNumber: Int64?
        public var shardingMethod: Qdrant.API.Collections.Request.Replace.ShardingMethod?
        public var replicationFactor: Int64?
        public var writeConsistencyFactor: Int64?
        public var onDiskPayload: Bool?
        public var payload: Qdrant.API.Collections.Request.Replace.Payload?
        public var idTracker: Qdrant.API.Collections.Request.Replace.IdTracker?
        public var rescoringStrategy: Qdrant.API.Collections.Request.Replace.RescoringStrategy?
        public var hnswConfig: Qdrant.API.Collections.Request.Replace.HnswConfig?
        public var walConfig: Qdrant.API.Collections.Request.Replace.WalConfig?
        public var optimizersConfig: Qdrant.API.Collections.Request.Replace.OptimizersConfig?
        public var quantizationConfig: Qdrant.API.Collections.Request.Replace.QuantizationConfig?
        public var sparseVectors: [String: Qdrant.SparseVectorParams]?
        public var strictModeConfig: Qdrant.API.Collections.Request.Replace.StrictModeConfig?
        public var metadata: Qdrant.API.Collections.Request.Replace.Metadata?

        public init(
            vectors: Qdrant.VectorsConfig? = nil,
            shardNumber: Int64? = nil,
            shardingMethod: Qdrant.API.Collections.Request.Replace.ShardingMethod? = nil,
            replicationFactor: Int64? = nil,
            writeConsistencyFactor: Int64? = nil,
            onDiskPayload: Bool? = nil,
            payload: Qdrant.API.Collections.Request.Replace.Payload? = nil,
            idTracker: Qdrant.API.Collections.Request.Replace.IdTracker? = nil,
            rescoringStrategy: Qdrant.API.Collections.Request.Replace.RescoringStrategy? = nil,
            hnswConfig: Qdrant.API.Collections.Request.Replace.HnswConfig? = nil,
            walConfig: Qdrant.API.Collections.Request.Replace.WalConfig? = nil,
            optimizersConfig: Qdrant.API.Collections.Request.Replace.OptimizersConfig? = nil,
            quantizationConfig: Qdrant.API.Collections.Request.Replace.QuantizationConfig? = nil,
            sparseVectors: [String: Qdrant.SparseVectorParams]? = nil,
            strictModeConfig: Qdrant.API.Collections.Request.Replace.StrictModeConfig? = nil,
            metadata: Qdrant.API.Collections.Request.Replace.Metadata? = nil
        ) {
            self.vectors = vectors
            self.shardNumber = shardNumber
            self.shardingMethod = shardingMethod
            self.replicationFactor = replicationFactor
            self.writeConsistencyFactor = writeConsistencyFactor
            self.onDiskPayload = onDiskPayload
            self.payload = payload
            self.idTracker = idTracker
            self.rescoringStrategy = rescoringStrategy
            self.hnswConfig = hnswConfig
            self.walConfig = walConfig
            self.optimizersConfig = optimizersConfig
            self.quantizationConfig = quantizationConfig
            self.sparseVectors = sparseVectors
            self.strictModeConfig = strictModeConfig
            self.metadata = metadata
        }
    }
}

extension Qdrant.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var vectors: Qdrant.API.Collections.Request.Update.Vectors?
        public var optimizersConfig: Qdrant.API.Collections.Request.Update.OptimizersConfig?
        public var params: Qdrant.API.Collections.Request.Update.Params?
        public var hnswConfig: Qdrant.API.Collections.Request.Update.HnswConfig?
        public var quantizationConfig: Qdrant.API.Collections.Request.Update.QuantizationConfig?
        public var sparseVectors: Qdrant.API.Collections.Request.Update.SparseVectors?
        public var strictModeConfig: Qdrant.API.Collections.Request.Update.StrictModeConfig?
        public var metadata: Qdrant.API.Collections.Request.Update.Metadata?
        public var rescoringStrategy: Qdrant.API.Collections.Request.Update.RescoringStrategy?

        public init(
            vectors: Qdrant.API.Collections.Request.Update.Vectors? = nil,
            optimizersConfig: Qdrant.API.Collections.Request.Update.OptimizersConfig? = nil,
            params: Qdrant.API.Collections.Request.Update.Params? = nil,
            hnswConfig: Qdrant.API.Collections.Request.Update.HnswConfig? = nil,
            quantizationConfig: Qdrant.API.Collections.Request.Update.QuantizationConfig? = nil,
            sparseVectors: Qdrant.API.Collections.Request.Update.SparseVectors? = nil,
            strictModeConfig: Qdrant.API.Collections.Request.Update.StrictModeConfig? = nil,
            metadata: Qdrant.API.Collections.Request.Update.Metadata? = nil,
            rescoringStrategy: Qdrant.API.Collections.Request.Update.RescoringStrategy? = nil
        ) {
            self.vectors = vectors
            self.optimizersConfig = optimizersConfig
            self.params = params
            self.hnswConfig = hnswConfig
            self.quantizationConfig = quantizationConfig
            self.sparseVectors = sparseVectors
            self.strictModeConfig = strictModeConfig
            self.metadata = metadata
            self.rescoringStrategy = rescoringStrategy
        }
    }
}

extension Qdrant.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FacetQuery: Hashable, Sendable, Form.Coded {
        public var consistency: Qdrant.API.Collections.Request.FacetQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: Qdrant.API.Collections.Request.FacetQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facet: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var shardKey: Qdrant.API.Collections.Request.Facet.ShardKey?
        public var limit: Int64?
        public var filter: Qdrant.API.Collections.Request.Facet.Filter?
        public var exact: Bool?

        public init(key: String, shardKey: Qdrant.API.Collections.Request.Facet.ShardKey? = nil, limit: Int64? = nil, filter: Qdrant.API.Collections.Request.Facet.Filter? = nil, exact: Bool? = nil) {
            self.key = key
            self.shardKey = shardKey
            self.limit = limit
            self.filter = filter
            self.exact = exact
        }
    }
}

extension Qdrant.API.Collections {
    public enum Reply {}
}

extension Qdrant.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionsResponse?

        public init(usage: Qdrant.API.Collections.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionsResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCollectionName: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Reply.GetCollectionName.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionInfo?

        public init(usage: Qdrant.API.Collections.Reply.GetCollectionName.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionInfo? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: Qdrant.API.Collections.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Reply.Update.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: Qdrant.API.Collections.Reply.Update.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Reply.Delete.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: Qdrant.API.Collections.Reply.Delete.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facet: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Reply.Facet.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.FacetResponse?

        public init(usage: Qdrant.API.Collections.Reply.Facet.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.FacetResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Reply.Get {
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

extension Qdrant.API.Collections.Reply.GetCollectionName {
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

extension Qdrant.API.Collections.Request.Replace.ShardingMethod {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case custom
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "custom": .custom
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .custom: "custom"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.API.Collections.Request.Replace.RescoringStrategy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case bySegment
        case byShard
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "by_segment": .bySegment
                case "by_shard": .byShard
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .bySegment: "by_segment"
            case .byShard: "by_shard"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum ShardingMethod: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.API.Collections.Request.Replace.ShardingMethod.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto"), .string("custom")].contains(json) {
                        return .choice(try Qdrant.API.Collections.Request.Replace.ShardingMethod.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.API.Collections.Request.Replace.ShardingMethod.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case payloadStorageParams(Qdrant.PayloadStorageParams)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .payloadStorageParams(try Qdrant.PayloadStorageParams.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .payloadStorageParams(let value): try Qdrant.PayloadStorageParams.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum IdTracker: Hashable, Sendable, JSON.Coded {
        indirect case idTrackerParams(Qdrant.IdTrackerParams)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .idTrackerParams(try Qdrant.IdTrackerParams.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .idTrackerParams(let value): try Qdrant.IdTrackerParams.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum RescoringStrategy: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.API.Collections.Request.Replace.RescoringStrategy.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto"), .string("by_segment"), .string("by_shard")].contains(json) {
                        return .choice(try Qdrant.API.Collections.Request.Replace.RescoringStrategy.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.API.Collections.Request.Replace.RescoringStrategy.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum HnswConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswConfigDiff(Qdrant.HnswConfigDiff)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .hnswConfigDiff(try Qdrant.HnswConfigDiff.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hnswConfigDiff(let value): try Qdrant.HnswConfigDiff.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum WalConfig: Hashable, Sendable, JSON.Coded {
        indirect case walConfigDiff(Qdrant.WalConfigDiff)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .walConfigDiff(try Qdrant.WalConfigDiff.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .walConfigDiff(let value): try Qdrant.WalConfigDiff.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum OptimizersConfig: Hashable, Sendable, JSON.Coded {
        indirect case optimizersConfigDiff(Qdrant.OptimizersConfigDiff)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .optimizersConfigDiff(try Qdrant.OptimizersConfigDiff.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .optimizersConfigDiff(let value): try Qdrant.OptimizersConfigDiff.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.QuantizationConfig)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.QuantizationConfig.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.QuantizationConfig.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum StrictModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeConfig(Qdrant.StrictModeConfig)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .strictModeConfig(try Qdrant.StrictModeConfig.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .strictModeConfig(let value): try Qdrant.StrictModeConfig.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Replace {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .payload(try JSON.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .payload(let value): try JSON.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Reply.Replace {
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

extension Qdrant.API.Collections.Request.Update.RescoringStrategy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case bySegment
        case byShard
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "by_segment": .bySegment
                case "by_shard": .byShard
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .bySegment: "by_segment"
            case .byShard: "by_shard"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum Vectors: Hashable, Sendable, JSON.Coded {
        indirect case vectorsConfigDiff([String: Qdrant.VectorParamsDiff])
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .vectorsConfigDiff(try JSON.Dictionary(Qdrant.VectorParamsDiff.coder).parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .vectorsConfigDiff(let value): try JSON.Dictionary(Qdrant.VectorParamsDiff.coder).json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum OptimizersConfig: Hashable, Sendable, JSON.Coded {
        indirect case optimizersConfigDiff(Qdrant.OptimizersConfigDiff)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .optimizersConfigDiff(try Qdrant.OptimizersConfigDiff.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .optimizersConfigDiff(let value): try Qdrant.OptimizersConfigDiff.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case collectionParamsDiff(Qdrant.CollectionParamsDiff)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .collectionParamsDiff(try Qdrant.CollectionParamsDiff.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .collectionParamsDiff(let value): try Qdrant.CollectionParamsDiff.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum HnswConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswConfigDiff(Qdrant.HnswConfigDiff)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .hnswConfigDiff(try Qdrant.HnswConfigDiff.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hnswConfigDiff(let value): try Qdrant.HnswConfigDiff.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.QuantizationConfigDiff)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.QuantizationConfigDiff.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.QuantizationConfigDiff.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum SparseVectors: Hashable, Sendable, JSON.Coded {
        indirect case sparseVectorsConfig([String: Qdrant.SparseVectorParams])
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .sparseVectorsConfig(try JSON.Dictionary(Qdrant.SparseVectorParams.coder).parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .sparseVectorsConfig(let value): try JSON.Dictionary(Qdrant.SparseVectorParams.coder).json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum StrictModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeConfig(Qdrant.StrictModeConfig)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .strictModeConfig(try Qdrant.StrictModeConfig.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .strictModeConfig(let value): try Qdrant.StrictModeConfig.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .payload(try JSON.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .payload(let value): try JSON.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Update {
    public enum RescoringStrategy: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.API.Collections.Request.Update.RescoringStrategy.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto"), .string("by_segment"), .string("by_shard")].contains(json) {
                        return .choice(try Qdrant.API.Collections.Request.Update.RescoringStrategy.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.API.Collections.Request.Update.RescoringStrategy.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Reply.Update {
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

extension Qdrant.API.Collections.Reply.Delete {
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

extension Qdrant.API.Collections.Request.FacetQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case majority
        case quorum
        case all
    }
}

extension Qdrant.API.Collections.Request.FacetQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(Qdrant.API.Collections.Request.FacetQuery.Consistency.Choice)
        public static var fields: Qdrant.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = Qdrant.read(Int64.fields, node) { return .integer(value) }
                    if let value = Qdrant.read(Qdrant.API.Collections.Request.FacetQuery.Consistency.Choice.fields, node) { return .choice(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .integer(let value): try Int64.fields.serialize(value, into: &node)
                    case .choice(let value): try Qdrant.API.Collections.Request.FacetQuery.Consistency.Choice.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Request.Facet {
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

extension Qdrant.API.Collections.Request.Facet {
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

extension Qdrant.API.Collections.Reply.Facet {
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
