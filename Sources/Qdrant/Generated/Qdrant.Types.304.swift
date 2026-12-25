public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackerTelemetry: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uuid: String
        public var segmentIds: [Int64]
        public var segmentUuids: [String]
        public var status: Qdrant.TrackerStatus
        public var startAt: String
        public var endAt: String?

        public init(name: String, uuid: String, segmentIds: [Int64], segmentUuids: [String], status: Qdrant.TrackerStatus, startAt: String, endAt: String? = nil) {
            self.name = name
            self.uuid = uuid
            self.segmentIds = segmentIds
            self.segmentUuids = segmentUuids
            self.status = status
            self.startAt = startAt
            self.endAt = endAt
        }
    }
}
