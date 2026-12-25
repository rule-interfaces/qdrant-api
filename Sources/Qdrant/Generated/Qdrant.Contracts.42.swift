public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Qdrant.API.Cluster {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var sharedIndexing: Qdrant.API.Cluster.Settings.SharedIndexing { get }
        }
    }
}

extension Qdrant.API.Cluster.Settings: HTTP.Interface {}
