public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictModeConfigOutput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxQueryLimit: Int64?
        public var maxTimeout: Int64?
        public var unindexedFilteringRetrieve: Bool?
        public var unindexedFilteringUpdate: Bool?
        public var requireTenantFilter: Bool?
        public var searchMaxHnswEf: Int64?
        public var searchAllowExact: Bool?
        public var searchMaxOversampling: Double?
        public var upsertMaxBatchsize: Int64?
        public var searchMaxBatchsize: Int64?
        public var maxCollectionVectorSizeBytes: Int64?
        public var readRateLimit: Int64?
        public var writeRateLimit: Int64?
        public var maxCollectionPayloadSizeBytes: Int64?
        public var maxPointsCount: Int64?
        public var filterMaxConditions: Int64?
        public var conditionMaxSize: Int64?
        public var multivectorConfig: Qdrant.StrictModeConfigOutput.MultivectorConfig?
        public var sparseConfig: Qdrant.StrictModeConfigOutput.SparseConfig?
        public var maxPayloadIndexCount: Int64?
        public var maxResidentMemoryPercent: Int64?

        public init(
            enabled: Bool? = nil,
            maxQueryLimit: Int64? = nil,
            maxTimeout: Int64? = nil,
            unindexedFilteringRetrieve: Bool? = nil,
            unindexedFilteringUpdate: Bool? = nil,
            requireTenantFilter: Bool? = nil,
            searchMaxHnswEf: Int64? = nil,
            searchAllowExact: Bool? = nil,
            searchMaxOversampling: Double? = nil,
            upsertMaxBatchsize: Int64? = nil,
            searchMaxBatchsize: Int64? = nil,
            maxCollectionVectorSizeBytes: Int64? = nil,
            readRateLimit: Int64? = nil,
            writeRateLimit: Int64? = nil,
            maxCollectionPayloadSizeBytes: Int64? = nil,
            maxPointsCount: Int64? = nil,
            filterMaxConditions: Int64? = nil,
            conditionMaxSize: Int64? = nil,
            multivectorConfig: Qdrant.StrictModeConfigOutput.MultivectorConfig? = nil,
            sparseConfig: Qdrant.StrictModeConfigOutput.SparseConfig? = nil,
            maxPayloadIndexCount: Int64? = nil,
            maxResidentMemoryPercent: Int64? = nil
        ) {
            self.enabled = enabled
            self.maxQueryLimit = maxQueryLimit
            self.maxTimeout = maxTimeout
            self.unindexedFilteringRetrieve = unindexedFilteringRetrieve
            self.unindexedFilteringUpdate = unindexedFilteringUpdate
            self.requireTenantFilter = requireTenantFilter
            self.searchMaxHnswEf = searchMaxHnswEf
            self.searchAllowExact = searchAllowExact
            self.searchMaxOversampling = searchMaxOversampling
            self.upsertMaxBatchsize = upsertMaxBatchsize
            self.searchMaxBatchsize = searchMaxBatchsize
            self.maxCollectionVectorSizeBytes = maxCollectionVectorSizeBytes
            self.readRateLimit = readRateLimit
            self.writeRateLimit = writeRateLimit
            self.maxCollectionPayloadSizeBytes = maxCollectionPayloadSizeBytes
            self.maxPointsCount = maxPointsCount
            self.filterMaxConditions = filterMaxConditions
            self.conditionMaxSize = conditionMaxSize
            self.multivectorConfig = multivectorConfig
            self.sparseConfig = sparseConfig
            self.maxPayloadIndexCount = maxPayloadIndexCount
            self.maxResidentMemoryPercent = maxResidentMemoryPercent
        }
    }
}

extension Qdrant.StrictModeConfigOutput {
    public enum MultivectorConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeMultivectorConfigOutput([String: Qdrant.StrictModeMultivectorOutput])
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .strictModeMultivectorConfigOutput(try JSON.Dictionary(Qdrant.StrictModeMultivectorOutput.coder).parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .strictModeMultivectorConfigOutput(let value): try JSON.Dictionary(Qdrant.StrictModeMultivectorOutput.coder).json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.StrictModeConfigOutput {
    public enum SparseConfig: Hashable, Sendable, JSON.Coded {
        indirect case strictModeSparseConfigOutput([String: Qdrant.StrictModeSparseOutput])
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .strictModeSparseConfigOutput(try JSON.Dictionary(Qdrant.StrictModeSparseOutput.coder).parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .strictModeSparseConfigOutput(let value): try JSON.Dictionary(Qdrant.StrictModeSparseOutput.coder).json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
