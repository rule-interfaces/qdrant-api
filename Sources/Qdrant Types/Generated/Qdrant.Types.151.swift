public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var image: JSON
        public var model: String
        public var options: JSON?

        public init(image: JSON, model: String, options: JSON? = nil) {
            self.image = image
            self.model = model
            self.options = options
        }
    }
}
