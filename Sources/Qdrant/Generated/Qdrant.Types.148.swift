public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgressTree: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var startedAt: String?
        public var finishedAt: String?
        public var durationSec: Double?
        public var done: Int64?
        public var total: Int64?
        public var children: [Qdrant.ProgressTree]?

        public init(name: String, startedAt: String? = nil, finishedAt: String? = nil, durationSec: Double? = nil, done: Int64? = nil, total: Int64? = nil, children: [Qdrant.ProgressTree]? = nil) {
            self.name = name
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.durationSec = durationSec
            self.done = done
            self.total = total
            self.children = children
        }
    }
}
