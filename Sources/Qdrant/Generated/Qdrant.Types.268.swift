public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log10Expression: Hashable, Sendable, JSON.Coded {
        public var log10: Qdrant.Expression

        public init(log10: Qdrant.Expression) {
            self.log10 = log10
        }
    }
}
