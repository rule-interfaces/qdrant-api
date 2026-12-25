public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NaiveFeedbackStrategyParams: Hashable, Sendable, JSON.Coded {
        public var a: Double
        public var b: Double
        public var c: Double

        public init(a: Double, b: Double, c: Double) {
            self.a = a
            self.b = b
            self.c = c
        }
    }
}
