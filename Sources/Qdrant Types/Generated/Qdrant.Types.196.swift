public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebApiTelemetry: Hashable, Sendable, JSON.Coded {
        public var responses: [String: [String: Qdrant.OperationDurationStatistics]]
        public var perCollectionResponses: [String: [String: [String: Qdrant.OperationDurationStatistics]]]?

        public init(responses: [String: [String: Qdrant.OperationDurationStatistics]], perCollectionResponses: [String: [String: [String: Qdrant.OperationDurationStatistics]]]? = nil) {
            self.responses = responses
            self.perCollectionResponses = perCollectionResponses
        }
    }
}
