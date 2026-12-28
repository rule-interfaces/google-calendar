public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCalendarContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var me: GoogleCalendarContracts.API.Users.Me { get }
        }
    }
}

extension GoogleCalendarContracts.API.Users: HTTP.Interface {}
