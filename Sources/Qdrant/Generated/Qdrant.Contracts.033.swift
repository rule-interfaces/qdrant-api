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

extension QdrantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var shards: QdrantContracts.API.Collections.Shards { get }
            var aliases: QdrantContracts.API.Collections.Aliases { get }
            var index: QdrantContracts.API.Collections.Index { get }
            var exists: QdrantContracts.API.Collections.Exists { get }
            var vectors: QdrantContracts.API.Collections.Vectors { get }
            var cluster: QdrantContracts.API.Collections.Cluster { get }
            var optimizations: QdrantContracts.API.Collections.Optimizations { get }
            var snapshots: QdrantContracts.API.Collections.Snapshots { get }
            var points: QdrantContracts.API.Collections.Points { get }
            func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Get
            func get(collectionName: String) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.GetCollectionName
            func replace(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Request.ReplaceQuery,
                _ request: QdrantContracts.API.Collections.Request.Replace
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Replace
            func update(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Request.UpdateQuery,
                _ request: QdrantContracts.API.Collections.Request.Update
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Update
            func delete(collectionName: String, _ query: QdrantContracts.API.Collections.Request.DeleteQuery) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Delete
            func facet(
                collectionName: String,
                _ query: QdrantContracts.API.Collections.Request.FacetQuery,
                _ request: QdrantContracts.API.Collections.Request.Facet
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Facet
        }
    }
}

extension QdrantContracts.API.Collections: HTTP.Interface {}

extension QdrantContracts.API.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
    }
}

extension QdrantContracts.API.Collections.GetCollectionName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
    }
}

extension QdrantContracts.API.Collections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        HTTP.Query.form(QdrantContracts.API.Collections.Request.ReplaceQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Request.Replace.self)
    }
}

extension QdrantContracts.API.Collections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "collections"
        \.collectionName
        HTTP.Query.form(QdrantContracts.API.Collections.Request.UpdateQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Request.Update.self)
    }
}

extension QdrantContracts.API.Collections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "collections"
        \.collectionName
        HTTP.Query.form(QdrantContracts.API.Collections.Request.DeleteQuery.self)
    }
}

extension QdrantContracts.API.Collections.Facet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        \.collectionName
        "facet"
        HTTP.Query.form(QdrantContracts.API.Collections.Request.FacetQuery.self)
        HTTP.Body.json(QdrantContracts.API.Collections.Request.Facet.self)
    }
}

extension QdrantContracts.API.Collections {
    public enum Request {}
}

extension QdrantContracts.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var vectors: Qdrant.VectorsConfig?
        public var shardNumber: UInt32?
        public var shardingMethod: QdrantContracts.API.Collections.Request.Replace.ShardingMethod?
        public var replicationFactor: UInt32?
        public var writeConsistencyFactor: UInt32?
        public var onDiskPayload: Bool?
        public var payload: QdrantContracts.API.Collections.Request.Replace.Payload?
        public var idTracker: QdrantContracts.API.Collections.Request.Replace.IdTracker?
        public var rescoringStrategy: QdrantContracts.API.Collections.Request.Replace.RescoringStrategy?
        public var hnswConfig: QdrantContracts.API.Collections.Request.Replace.HnswConfig?
        public var walConfig: QdrantContracts.API.Collections.Request.Replace.WalConfig?
        public var optimizersConfig: QdrantContracts.API.Collections.Request.Replace.OptimizersConfig?
        public var quantizationConfig: QdrantContracts.API.Collections.Request.Replace.QuantizationConfig?
        public var sparseVectors: [String: Qdrant.SparseVectorParams]?
        public var strictModeConfig: QdrantContracts.API.Collections.Request.Replace.StrictModeConfig?
        public var metadata: QdrantContracts.API.Collections.Request.Replace.Metadata?

        public init(
            vectors: Qdrant.VectorsConfig? = nil,
            shardNumber: UInt32? = nil,
            shardingMethod: QdrantContracts.API.Collections.Request.Replace.ShardingMethod? = nil,
            replicationFactor: UInt32? = nil,
            writeConsistencyFactor: UInt32? = nil,
            onDiskPayload: Bool? = nil,
            payload: QdrantContracts.API.Collections.Request.Replace.Payload? = nil,
            idTracker: QdrantContracts.API.Collections.Request.Replace.IdTracker? = nil,
            rescoringStrategy: QdrantContracts.API.Collections.Request.Replace.RescoringStrategy? = nil,
            hnswConfig: QdrantContracts.API.Collections.Request.Replace.HnswConfig? = nil,
            walConfig: QdrantContracts.API.Collections.Request.Replace.WalConfig? = nil,
            optimizersConfig: QdrantContracts.API.Collections.Request.Replace.OptimizersConfig? = nil,
            quantizationConfig: QdrantContracts.API.Collections.Request.Replace.QuantizationConfig? = nil,
            sparseVectors: [String: Qdrant.SparseVectorParams]? = nil,
            strictModeConfig: QdrantContracts.API.Collections.Request.Replace.StrictModeConfig? = nil,
            metadata: QdrantContracts.API.Collections.Request.Replace.Metadata? = nil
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

extension QdrantContracts.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var vectors: QdrantContracts.API.Collections.Request.Update.Vectors?
        public var optimizersConfig: QdrantContracts.API.Collections.Request.Update.OptimizersConfig?
        public var params: QdrantContracts.API.Collections.Request.Update.Params?
        public var hnswConfig: QdrantContracts.API.Collections.Request.Update.HnswConfig?
        public var quantizationConfig: QdrantContracts.API.Collections.Request.Update.QuantizationConfig?
        public var sparseVectors: QdrantContracts.API.Collections.Request.Update.SparseVectors?
        public var strictModeConfig: QdrantContracts.API.Collections.Request.Update.StrictModeConfig?
        public var metadata: QdrantContracts.API.Collections.Request.Update.Metadata?
        public var rescoringStrategy: QdrantContracts.API.Collections.Request.Update.RescoringStrategy?

        public init(
            vectors: QdrantContracts.API.Collections.Request.Update.Vectors? = nil,
            optimizersConfig: QdrantContracts.API.Collections.Request.Update.OptimizersConfig? = nil,
            params: QdrantContracts.API.Collections.Request.Update.Params? = nil,
            hnswConfig: QdrantContracts.API.Collections.Request.Update.HnswConfig? = nil,
            quantizationConfig: QdrantContracts.API.Collections.Request.Update.QuantizationConfig? = nil,
            sparseVectors: QdrantContracts.API.Collections.Request.Update.SparseVectors? = nil,
            strictModeConfig: QdrantContracts.API.Collections.Request.Update.StrictModeConfig? = nil,
            metadata: QdrantContracts.API.Collections.Request.Update.Metadata? = nil,
            rescoringStrategy: QdrantContracts.API.Collections.Request.Update.RescoringStrategy? = nil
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

extension QdrantContracts.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FacetQuery: Hashable, Sendable, Form.Coded {
        public var consistency: QdrantContracts.API.Collections.Request.FacetQuery.Consistency?
        public var timeout: Int64?

        public init(consistency: QdrantContracts.API.Collections.Request.FacetQuery.Consistency? = nil, timeout: Int64? = nil) {
            self.consistency = consistency
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facet: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var shardKey: QdrantContracts.API.Collections.Request.Facet.ShardKey?
        public var limit: UInt?
        public var filter: QdrantContracts.API.Collections.Request.Facet.Filter?
        public var exact: Bool?

        public init(
            key: String,
            shardKey: QdrantContracts.API.Collections.Request.Facet.ShardKey? = nil,
            limit: UInt? = nil,
            filter: QdrantContracts.API.Collections.Request.Facet.Filter? = nil,
            exact: Bool? = nil
        ) {
            self.key = key
            self.shardKey = shardKey
            self.limit = limit
            self.filter = filter
            self.exact = exact
        }
    }
}

extension QdrantContracts.API.Collections {
    public enum Reply {}
}

extension QdrantContracts.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionsResponse?

        public init(usage: QdrantContracts.API.Collections.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionsResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCollectionName: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Reply.GetCollectionName.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.CollectionInfo?

        public init(usage: QdrantContracts.API.Collections.Reply.GetCollectionName.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.CollectionInfo? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Collections.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Reply.Update.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Collections.Reply.Update.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Reply.Delete.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Collections.Reply.Delete.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facet: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Collections.Reply.Facet.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.FacetResponse?

        public init(usage: QdrantContracts.API.Collections.Reply.Facet.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.FacetResponse? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Collections.Reply.Get.Usage {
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

extension QdrantContracts.API.Collections.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Reply.GetCollectionName.Usage {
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

extension QdrantContracts.API.Collections.Reply.GetCollectionName {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace.ShardingMethod.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension QdrantContracts.API.Collections.Request.Replace.ShardingMethod {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto"), .string("custom")].contains(json) {
                    return .choice(try QdrantContracts.API.Collections.Request.Replace.ShardingMethod.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try QdrantContracts.API.Collections.Request.Replace.ShardingMethod.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Request.Replace.ShardingMethod {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case custom
        case other(String)
    }
}

extension QdrantContracts.API.Collections.Request.Replace.Payload {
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

extension QdrantContracts.API.Collections.Request.Replace.IdTracker {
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

extension QdrantContracts.API.Collections.Request.Replace.RescoringStrategy.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "by_segment": .bySegment
            case "by_shard": .byShard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .bySegment: "by_segment"
        case .byShard: "by_shard"
        case .other(let value): value
        }
    }
}

extension QdrantContracts.API.Collections.Request.Replace.RescoringStrategy {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto"), .string("by_segment"), .string("by_shard")].contains(json) {
                    return .choice(try QdrantContracts.API.Collections.Request.Replace.RescoringStrategy.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try QdrantContracts.API.Collections.Request.Replace.RescoringStrategy.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Request.Replace.RescoringStrategy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case bySegment
        case byShard
        case other(String)
    }
}

extension QdrantContracts.API.Collections.Request.Replace.HnswConfig {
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

extension QdrantContracts.API.Collections.Request.Replace.WalConfig {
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

extension QdrantContracts.API.Collections.Request.Replace.OptimizersConfig {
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

extension QdrantContracts.API.Collections.Request.Replace.QuantizationConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .quantizationConfig(try Qdrant.QuantizationConfig.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .quantizationConfig(let value): try Qdrant.QuantizationConfig.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Request.Replace.StrictModeConfig {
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

extension QdrantContracts.API.Collections.Request.Replace.Metadata {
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

extension QdrantContracts.API.Collections.Request.Replace {
    public enum ShardingMethod: Hashable, Sendable, JSON.Coded {
        indirect case choice(QdrantContracts.API.Collections.Request.Replace.ShardingMethod.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case payloadStorageParams(Qdrant.PayloadStorageParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum IdTracker: Hashable, Sendable, JSON.Coded {
        indirect case idTrackerParams(Qdrant.IdTrackerParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum RescoringStrategy: Hashable, Sendable, JSON.Coded {
        indirect case choice(QdrantContracts.API.Collections.Request.Replace.RescoringStrategy.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum HnswConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswConfigDiff(Qdrant.HnswConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum WalConfig: Hashable, Sendable, JSON.Coded {
        indirect case walConfigDiff(Qdrant.WalConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum OptimizersConfig: Hashable, Sendable, JSON.Coded {
        indirect case optimizersConfigDiff(Qdrant.OptimizersConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfig(Qdrant.QuantizationConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum StrictModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeConfig(Qdrant.StrictModeConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Replace {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Reply.Replace.Usage {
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

extension QdrantContracts.API.Collections.Reply.Replace {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update.Vectors {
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

extension QdrantContracts.API.Collections.Request.Update.OptimizersConfig {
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

extension QdrantContracts.API.Collections.Request.Update.Params {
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

extension QdrantContracts.API.Collections.Request.Update.HnswConfig {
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

extension QdrantContracts.API.Collections.Request.Update.QuantizationConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .quantizationConfigDiff(try Qdrant.QuantizationConfigDiff.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .quantizationConfigDiff(let value): try Qdrant.QuantizationConfigDiff.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Request.Update.SparseVectors {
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

extension QdrantContracts.API.Collections.Request.Update.StrictModeConfig {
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

extension QdrantContracts.API.Collections.Request.Update.Metadata {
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

extension QdrantContracts.API.Collections.Request.Update.RescoringStrategy.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "by_segment": .bySegment
            case "by_shard": .byShard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .bySegment: "by_segment"
        case .byShard: "by_shard"
        case .other(let value): value
        }
    }
}

extension QdrantContracts.API.Collections.Request.Update.RescoringStrategy {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto"), .string("by_segment"), .string("by_shard")].contains(json) {
                    return .choice(try QdrantContracts.API.Collections.Request.Update.RescoringStrategy.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try QdrantContracts.API.Collections.Request.Update.RescoringStrategy.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Request.Update.RescoringStrategy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case bySegment
        case byShard
        case other(String)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum Vectors: Hashable, Sendable, JSON.Coded {
        indirect case vectorsConfigDiff([String: Qdrant.VectorParamsDiff])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum OptimizersConfig: Hashable, Sendable, JSON.Coded {
        indirect case optimizersConfigDiff(Qdrant.OptimizersConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case collectionParamsDiff(Qdrant.CollectionParamsDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum HnswConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswConfigDiff(Qdrant.HnswConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum QuantizationConfig: Hashable, Sendable, JSON.Coded {
        indirect case quantizationConfigDiff(Qdrant.QuantizationConfigDiff)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum SparseVectors: Hashable, Sendable, JSON.Coded {
        indirect case sparseVectorsConfig([String: Qdrant.SparseVectorParams])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum StrictModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeConfig(Qdrant.StrictModeConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Update {
    public enum RescoringStrategy: Hashable, Sendable, JSON.Coded {
        indirect case choice(QdrantContracts.API.Collections.Request.Update.RescoringStrategy.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Reply.Update.Usage {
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

extension QdrantContracts.API.Collections.Reply.Update {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Reply.Delete.Usage {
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

extension QdrantContracts.API.Collections.Reply.Delete {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.FacetQuery.Consistency.Choice {
    public var description: String { rawValue }
}

extension QdrantContracts.API.Collections.Request.FacetQuery.Consistency {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt.fields, node) { return .integer(value) }
                if let value = Qdrant.read(QdrantContracts.API.Collections.Request.FacetQuery.Consistency.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt.fields.serialize(value, into: &node)
                case .choice(let value): try QdrantContracts.API.Collections.Request.FacetQuery.Consistency.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension QdrantContracts.API.Collections.Request.FacetQuery.Consistency {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case majority
        case quorum
        case all
    }
}

extension QdrantContracts.API.Collections.Request.FacetQuery {
    public indirect enum Consistency: Hashable, Sendable, Form.Coded {
        case integer(UInt)
        case choice(QdrantContracts.API.Collections.Request.FacetQuery.Consistency.Choice)
    }
}

extension QdrantContracts.API.Collections.Request.Facet.ShardKey {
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

extension QdrantContracts.API.Collections.Request.Facet.Filter {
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

extension QdrantContracts.API.Collections.Request.Facet {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Request.Facet {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Collections.Reply.Facet.Usage {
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

extension QdrantContracts.API.Collections.Reply.Facet {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
