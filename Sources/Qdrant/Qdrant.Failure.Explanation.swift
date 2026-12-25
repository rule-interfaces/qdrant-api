public import JSON
public import JSON_Macros

extension Qdrant.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var status: Status?

        public init(status: Status? = nil) {
            self.status = status
        }
    }
}
