public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Qdrant {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var collections: Qdrant.API.Collections { get }
            var telemetry: Qdrant.API.Telemetry { get }
            var metrics: Qdrant.API.Metrics { get }
            var healthz: Qdrant.API.Healthz { get }
            var livez: Qdrant.API.Livez { get }
            var readyz: Qdrant.API.Readyz { get }
            var issues: Qdrant.API.Issues { get }
            var cluster: Qdrant.API.Cluster { get }
            var quotas: Qdrant.API.Quotas { get }
            var aliases: Qdrant.API.Aliases { get }
            var snapshots: Qdrant.API.Snapshots { get }
            func get() async throws(Qdrant.Failure) -> Qdrant.VersionInfo
        }
    }
}

extension Qdrant.API: HTTP.Interface {}

extension Qdrant.API.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
    }
}
