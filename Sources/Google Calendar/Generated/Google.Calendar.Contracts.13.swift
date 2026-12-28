public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCalendarContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            var calendarList: GoogleCalendarContracts.API.Users.Me.CalendarList { get }
            var settings: GoogleCalendarContracts.API.Users.Me.Settings { get }
        }
    }
}

extension GoogleCalendarContracts.API.Users.Me: HTTP.Interface {}
