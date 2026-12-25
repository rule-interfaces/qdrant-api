public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentInfo: Hashable, Sendable, JSON.Coded {
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var segmentType: Qdrant.SegmentInfo.SegmentType
        public var numVectors: UInt
        public var numPoints: UInt
        public var numIndexedVectors: UInt
        public var numDeletedVectors: UInt
        public var vectorsSizeBytes: UInt
        public var payloadsSizeBytes: UInt
        public var ramUsageBytes: UInt
        public var diskUsageBytes: UInt
        public var isAppendable: Bool
        public var indexSchema: [String: Qdrant.PayloadIndexInfo]
        public var vectorData: [String: Qdrant.VectorDataInfo]
        public var numDeferredPoints: UInt?
        public var numDeletedDeferredPoints: UInt?
        public var payloadStorageIoBackend: Qdrant.SegmentInfo.PayloadStorageIoBackend?
        public var deferredInternalId: UInt32?

        public init(
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            segmentType: Qdrant.SegmentInfo.SegmentType,
            numVectors: UInt,
            numPoints: UInt,
            numIndexedVectors: UInt,
            numDeletedVectors: UInt,
            vectorsSizeBytes: UInt,
            payloadsSizeBytes: UInt,
            ramUsageBytes: UInt,
            diskUsageBytes: UInt,
            isAppendable: Bool,
            indexSchema: [String: Qdrant.PayloadIndexInfo],
            vectorData: [String: Qdrant.VectorDataInfo],
            numDeferredPoints: UInt? = nil,
            numDeletedDeferredPoints: UInt? = nil,
            payloadStorageIoBackend: Qdrant.SegmentInfo.PayloadStorageIoBackend? = nil,
            deferredInternalId: UInt32? = nil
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

extension Qdrant.SegmentInfo.SegmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plain": .plain
            case "indexed": .indexed
            case "special": .special
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plain: "plain"
        case .indexed: "indexed"
        case .special: "special"
        case .other(let value): value
        }
    }
}

extension Qdrant.SegmentInfo.PayloadStorageIoBackend.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mmap": .mmap
            case "io_uring": .ioUring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mmap: "mmap"
        case .ioUring: "io_uring"
        case .other(let value): value
        }
    }
}

extension Qdrant.SegmentInfo.PayloadStorageIoBackend {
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

extension Qdrant.SegmentInfo.PayloadStorageIoBackend {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mmap
        case ioUring
        case other(String)
    }
}

extension Qdrant.SegmentInfo {
    public enum SegmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case indexed
        case special
        case other(String)
    }
}

extension Qdrant.SegmentInfo {
    public enum PayloadStorageIoBackend: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SegmentInfo.PayloadStorageIoBackend.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
