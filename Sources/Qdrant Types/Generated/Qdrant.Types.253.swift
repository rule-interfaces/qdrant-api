public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatetimeExpression: Hashable, Sendable, JSON.Coded {
        public var datetime: String

        public init(datetime: String) {
            self.datetime = datetime
        }
    }
}
