public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HnswConfig: Hashable, Sendable, JSON.Coded {
        public var m: Int64
        public var fullScanThreshold: Int64
        public var efConstruct: Int64?
        public var maxIndexingThreads: Int64?
        public var onDisk: Bool?
        public var memory: Qdrant.HnswConfig.Memory?
        public var payloadM: Int64?
        public var inlineStorage: Bool?
        public var indexingAlgorithm: Qdrant.HnswConfig.IndexingAlgorithm?
        public var indexingEffort: Qdrant.HnswConfig.IndexingEffort?

        public init(
            m: Int64,
            fullScanThreshold: Int64,
            efConstruct: Int64? = nil,
            maxIndexingThreads: Int64? = nil,
            onDisk: Bool? = nil,
            memory: Qdrant.HnswConfig.Memory? = nil,
            payloadM: Int64? = nil,
            inlineStorage: Bool? = nil,
            indexingAlgorithm: Qdrant.HnswConfig.IndexingAlgorithm? = nil,
            indexingEffort: Qdrant.HnswConfig.IndexingEffort? = nil
        ) {
            self.m = m
            self.fullScanThreshold = fullScanThreshold
            self.efConstruct = efConstruct
            self.maxIndexingThreads = maxIndexingThreads
            self.onDisk = onDisk
            self.memory = memory
            self.payloadM = payloadM
            self.inlineStorage = inlineStorage
            self.indexingAlgorithm = indexingAlgorithm
            self.indexingEffort = indexingEffort
        }
    }
}

extension Qdrant.HnswConfig.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case cold
        case cached
        case pinned
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "cold": .cold
                case "cached": .cached
                case "pinned": .pinned
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .cold: "cold"
            case .cached: "cached"
            case .pinned: "pinned"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.HnswConfig.IndexingAlgorithm {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case hnsw
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "hnsw": .hnsw
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .hnsw: "hnsw"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.HnswConfig.IndexingEffort {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case xhigh
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.HnswConfig {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.HnswConfig.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.HnswConfig.Memory.Choice.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.HnswConfig.Memory.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.HnswConfig {
    public enum IndexingAlgorithm: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.HnswConfig.IndexingAlgorithm.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto"), .string("hnsw")].contains(json) { return .choice(try Qdrant.HnswConfig.IndexingAlgorithm.Choice.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.HnswConfig.IndexingAlgorithm.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.HnswConfig {
    public enum IndexingEffort: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.HnswConfig.IndexingEffort.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("low"), .string("medium"), .string("high"), .string("xhigh")].contains(json) {
                        return .choice(try Qdrant.HnswConfig.IndexingEffort.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.HnswConfig.IndexingEffort.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
