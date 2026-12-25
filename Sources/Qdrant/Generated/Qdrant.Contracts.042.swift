public import HTTP
public import HTTP_Router_Interface
public import Interface

extension QdrantContracts.API.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var sharedIndexing: QdrantContracts.API.Cluster.Settings.SharedIndexing { get }
        }
    }
}

extension QdrantContracts.API.Cluster.Settings: HTTP.Interface {}
