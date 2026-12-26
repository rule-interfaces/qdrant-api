public import JSON
public import JSON_Macros
public import Qdrant_Types

extension Qdrant.Failure.Explanation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Status: JSON.Coded, Hashable, Sendable {
        public var error: String?

        public init(error: String? = nil) {
            self.error = error
        }
    }
}
