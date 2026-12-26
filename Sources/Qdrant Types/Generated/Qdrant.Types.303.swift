public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackerTelemetry: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var segmentIds: [UInt]
        public var segmentUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var status: Qdrant.TrackerStatus
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            segmentIds: [UInt],
            segmentUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            status: Qdrant.TrackerStatus,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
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
