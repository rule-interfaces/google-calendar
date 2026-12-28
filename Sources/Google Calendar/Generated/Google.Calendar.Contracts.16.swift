public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCalendarContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var stop: GoogleCalendarContracts.API.Channels.Stop { get }
        }
    }
}

extension GoogleCalendarContracts.API.Channels: HTTP.Interface {}
