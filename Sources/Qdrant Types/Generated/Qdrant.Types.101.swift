public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQueueInfo: Hashable, Sendable, JSON.Coded {
        public var length: UInt
        public var deferredPoints: UInt?

        public init(length: UInt, deferredPoints: UInt? = nil) {
            self.length = length
            self.deferredPoints = deferredPoints
        }
    }
}
