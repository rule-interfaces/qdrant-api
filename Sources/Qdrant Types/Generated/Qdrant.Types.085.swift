public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuantizationSearchParams: Hashable, Sendable, JSON.Coded {
        public var ignore: Bool?
        public var rescore: Bool?
        public var oversampling: Double?

        public init(ignore: Bool? = nil, rescore: Bool? = nil, oversampling: Double? = nil) {
            self.ignore = ignore
            self.rescore = rescore
            self.oversampling = oversampling
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcornSearchParams: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?
        public var maxSelectivity: Double?

        public init(enable: Bool? = nil, maxSelectivity: Double? = nil) {
            self.enable = enable
            self.maxSelectivity = maxSelectivity
        }
    }
}
