public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarQuantization: Hashable, Sendable, JSON.Coded {
        public var scalar: Qdrant.ScalarQuantizationConfig

        public init(scalar: Qdrant.ScalarQuantizationConfig) {
            self.scalar = scalar
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductQuantization: Hashable, Sendable, JSON.Coded {
        public var product: Qdrant.ProductQuantizationConfig

        public init(product: Qdrant.ProductQuantizationConfig) {
            self.product = product
        }
    }
}
