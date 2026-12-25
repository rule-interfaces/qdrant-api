public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentInfo: Hashable, Sendable, JSON.Coded {
        public var uuid: String
        public var segmentType: Qdrant.SegmentInfo.SegmentType
        public var numVectors: Int64
        public var numPoints: Int64
        public var numIndexedVectors: Int64
        public var numDeletedVectors: Int64
        public var vectorsSizeBytes: Int64
        public var payloadsSizeBytes: Int64
        public var ramUsageBytes: Int64
        public var diskUsageBytes: Int64
        public var isAppendable: Bool
        public var indexSchema: [String: Qdrant.PayloadIndexInfo]
        public var vectorData: [String: Qdrant.VectorDataInfo]
        public var numDeferredPoints: Int64?
        public var numDeletedDeferredPoints: Int64?
        public var payloadStorageIoBackend: Qdrant.SegmentInfo.PayloadStorageIoBackend?
        public var deferredInternalId: Int64?

        public init(
            uuid: String,
            segmentType: Qdrant.SegmentInfo.SegmentType,
            numVectors: Int64,
            numPoints: Int64,
            numIndexedVectors: Int64,
            numDeletedVectors: Int64,
            vectorsSizeBytes: Int64,
            payloadsSizeBytes: Int64,
            ramUsageBytes: Int64,
            diskUsageBytes: Int64,
            isAppendable: Bool,
            indexSchema: [String: Qdrant.PayloadIndexInfo],
            vectorData: [String: Qdrant.VectorDataInfo],
            numDeferredPoints: Int64? = nil,
            numDeletedDeferredPoints: Int64? = nil,
            payloadStorageIoBackend: Qdrant.SegmentInfo.PayloadStorageIoBackend? = nil,
            deferredInternalId: Int64? = nil
        ) {
            self.uuid = uuid
            self.segmentType = segmentType
            self.numVectors = numVectors
            self.numPoints = numPoints
            self.numIndexedVectors = numIndexedVectors
            self.numDeletedVectors = numDeletedVectors
            self.vectorsSizeBytes = vectorsSizeBytes
            self.payloadsSizeBytes = payloadsSizeBytes
            self.ramUsageBytes = ramUsageBytes
            self.diskUsageBytes = diskUsageBytes
            self.isAppendable = isAppendable
            self.indexSchema = indexSchema
            self.vectorData = vectorData
            self.numDeferredPoints = numDeferredPoints
            self.numDeletedDeferredPoints = numDeletedDeferredPoints
            self.payloadStorageIoBackend = payloadStorageIoBackend
            self.deferredInternalId = deferredInternalId
        }
    }
}

extension Qdrant.SegmentInfo.PayloadStorageIoBackend {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case mmap
        case ioUring
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "mmap": .mmap
                case "io_uring": .ioUring
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .mmap: "mmap"
            case .ioUring: "io_uring"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.SegmentInfo {
    public enum SegmentType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case plain
        case indexed
        case special
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "plain": .plain
                case "indexed": .indexed
                case "special": .special
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .plain: "plain"
            case .indexed: "indexed"
            case .special: "special"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.SegmentInfo {
    public enum PayloadStorageIoBackend: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SegmentInfo.PayloadStorageIoBackend.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("mmap"), .string("io_uring")].contains(json) { return .choice(try Qdrant.SegmentInfo.PayloadStorageIoBackend.Choice.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.SegmentInfo.PayloadStorageIoBackend.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
