public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DivExpression: Hashable, Sendable, JSON.Coded {
        public var div: Qdrant.DivParams

        public init(div: Qdrant.DivParams) {
            self.div = div
        }
    }
}
