public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceObject: Hashable, Sendable, JSON.Coded {
        public var object: JSON
        public var model: String
        public var options: JSON?

        public init(object: JSON, model: String, options: JSON? = nil) {
            self.object = object
            self.model = model
            self.options = options
        }
    }
}
