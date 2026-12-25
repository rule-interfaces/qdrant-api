public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatetimeKeyExpression: Hashable, Sendable, JSON.Coded {
        public var datetimeKey: String

        public init(datetimeKey: String) {
            self.datetimeKey = datetimeKey
        }
    }
}
