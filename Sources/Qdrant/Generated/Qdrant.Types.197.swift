public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterConfigTelemetry: Hashable, Sendable, JSON.Coded {
        public var grpcTimeoutMs: Int64
        public var p2p: Qdrant.P2pConfigTelemetry
        public var consensus: Qdrant.ConsensusConfigTelemetry

        public init(grpcTimeoutMs: Int64, p2p: Qdrant.P2pConfigTelemetry, consensus: Qdrant.ConsensusConfigTelemetry) {
            self.grpcTimeoutMs = grpcTimeoutMs
            self.p2p = p2p
            self.consensus = consensus
        }
    }
}
