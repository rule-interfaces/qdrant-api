public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionInfo: Hashable, Sendable, JSON.Coded {
        public var status: Qdrant.CollectionInfo.Status
        public var optimizerStatus: Qdrant.OptimizersStatus
        public var segmentsCount: Int64
        public var config: Qdrant.CollectionConfig
        public var payloadSchema: [String: Qdrant.PayloadIndexInfo]
        public var warnings: [Qdrant.CollectionWarning]?
        public var indexedVectorsCount: Int64?
        public var pointsCount: Int64?
        public var updateQueue: Qdrant.CollectionInfo.UpdateQueue?
        public var createdAt: String?

        public init(
            status: Qdrant.CollectionInfo.Status,
            optimizerStatus: Qdrant.OptimizersStatus,
            segmentsCount: Int64,
            config: Qdrant.CollectionConfig,
            payloadSchema: [String: Qdrant.PayloadIndexInfo],
            warnings: [Qdrant.CollectionWarning]? = nil,
            indexedVectorsCount: Int64? = nil,
            pointsCount: Int64? = nil,
            updateQueue: Qdrant.CollectionInfo.UpdateQueue? = nil,
            createdAt: String? = nil
        ) {
            self.status = status
            self.optimizerStatus = optimizerStatus
            self.segmentsCount = segmentsCount
            self.config = config
            self.payloadSchema = payloadSchema
            self.warnings = warnings
            self.indexedVectorsCount = indexedVectorsCount
            self.pointsCount = pointsCount
            self.updateQueue = updateQueue
            self.createdAt = createdAt
        }
    }
}

extension Qdrant.CollectionInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case green
        case yellow
        case grey
        case red
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "green": .green
                case "yellow": .yellow
                case "grey": .grey
                case "red": .red
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .green: "green"
            case .yellow: "yellow"
            case .grey: "grey"
            case .red: "red"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.CollectionInfo {
    public enum UpdateQueue: Hashable, Sendable, JSON.Coded {
        indirect case updateQueueInfo(Qdrant.UpdateQueueInfo)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["length"]) { return .updateQueueInfo(try Qdrant.UpdateQueueInfo.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .updateQueueInfo(let value): try Qdrant.UpdateQueueInfo.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
