public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCalendarContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var calendars: GoogleCalendarContracts.API.Calendars { get }
            var users: GoogleCalendarContracts.API.Users { get }
            var channels: GoogleCalendarContracts.API.Channels { get }
            var colors: GoogleCalendarContracts.API.Colors { get }
            var freeBusy: GoogleCalendarContracts.API.FreeBusy { get }
        }
    }
}

extension GoogleCalendarContracts.API: HTTP.Interface {}
