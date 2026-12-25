public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleQuery: Hashable, Sendable, JSON.Coded {
        public let sample: Qdrant.SampleQuery.Sample

        public init() {
            self.sample = .random
        }

        private init(sample: Qdrant.SampleQuery.Sample) {
            self.sample = sample
        }
    }
}

extension Qdrant.SampleQuery.Sample {
    public var description: String { rawValue }
}

extension Qdrant.SampleQuery {
    public enum Sample: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case random
    }
}
