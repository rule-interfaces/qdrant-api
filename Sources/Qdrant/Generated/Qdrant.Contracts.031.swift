public import HTTP
public import HTTP_Router_Interface
public import Interface

extension QdrantContracts.API.Collections.Points {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var matrix: QdrantContracts.API.Collections.Points.Search.Matrix { get }
        }
    }
}

extension QdrantContracts.API.Collections.Points.Search: HTTP.Interface {}
