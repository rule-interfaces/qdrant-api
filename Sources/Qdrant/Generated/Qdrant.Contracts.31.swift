public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Qdrant.API.Collections.Points {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var matrix: Qdrant.API.Collections.Points.Search.Matrix { get }
        }
    }
}

extension Qdrant.API.Collections.Points.Search: HTTP.Interface {}
