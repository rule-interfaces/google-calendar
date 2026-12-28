public import Google_Calendar_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCalendarContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Colors: Colors.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Google.Calendar.Failure) -> Google.Calendar.Colors
        }
    }
}

extension GoogleCalendarContracts.API.Colors: HTTP.Interface {}

extension GoogleCalendarContracts.API.Colors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calendar/v3/colors"
    }
}
