public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HnswGlobalConfig: Hashable, Sendable, JSON.Coded {
        public var healingThreshold: Double?

        public init(healingThreshold: Double? = nil) {
            self.healingThreshold = healingThreshold
        }
    }
}
