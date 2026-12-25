public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQueueInfo: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var deferredPoints: Int64?

        public init(length: Int64, deferredPoints: Int64? = nil) {
            self.length = length
            self.deferredPoints = deferredPoints
        }
    }
}
