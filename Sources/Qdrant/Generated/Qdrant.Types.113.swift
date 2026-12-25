public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestsTelemetry: Hashable, Sendable, JSON.Coded {
        public var rest: Qdrant.WebApiTelemetry
        public var grpc: Qdrant.GrpcTelemetry

        public init(rest: Qdrant.WebApiTelemetry, grpc: Qdrant.GrpcTelemetry) {
            self.rest = rest
            self.grpc = grpc
        }
    }
}
