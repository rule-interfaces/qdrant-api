public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinaryQuantization: Hashable, Sendable, JSON.Coded {
        public var binary: Qdrant.BinaryQuantizationConfig

        public init(binary: Qdrant.BinaryQuantizationConfig) {
            self.binary = binary
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurboQuantization: Hashable, Sendable, JSON.Coded {
        public var turbo: Qdrant.TurboQuantQuantizationConfig

        public init(turbo: Qdrant.TurboQuantQuantizationConfig) {
            self.turbo = turbo
        }
    }
}
