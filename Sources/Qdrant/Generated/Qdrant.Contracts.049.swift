public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Qdrant_Types

extension QdrantContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var collections: QdrantContracts.API.Collections { get }
            var telemetry: QdrantContracts.API.Telemetry { get }
            var metrics: QdrantContracts.API.Metrics { get }
            var healthz: QdrantContracts.API.Healthz { get }
            var livez: QdrantContracts.API.Livez { get }
            var readyz: QdrantContracts.API.Readyz { get }
            var issues: QdrantContracts.API.Issues { get }
            var cluster: QdrantContracts.API.Cluster { get }
            var quotas: QdrantContracts.API.Quotas { get }
            var aliases: QdrantContracts.API.Aliases { get }
            var snapshots: QdrantContracts.API.Snapshots { get }
            func get() async throws(Qdrant.Failure) -> Qdrant.VersionInfo
        }
    }
}

extension QdrantContracts.API: HTTP.Interface {}

extension QdrantContracts.API.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
    }
}
