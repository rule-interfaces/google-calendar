import Google_Calendar
import Google_Calendar_Test_Support
import Testing

@Suite struct `Google.Calendar.API.Laws Tests` {}

extension `Google.Calendar.API.Laws Tests` {
    static let calls: [(call: Google.Calendar.API.Call, method: HTTP.Method, target: String)] = [
        (.calendars(.get(.init(calendarId: "primary", .init()))), .get, "/calendar/v3/calendars/primary"),
        (.calendars(.create(.init(.init(), .init(summary: "Team")))), .post, "/calendar/v3/calendars"),
        (.calendars(.events(.list(.init(calendarId: "primary", .init(maxResults: 2))))), .get, "/calendar/v3/calendars/primary/events?maxResults=2"),
        (.calendars(.events(.quickAdd(.create(.init(calendarId: "primary", .init(text: "Lunch")))))), .post, "/calendar/v3/calendars/primary/events/quickAdd?text=Lunch"),
        (.freeBusy(.query(.init(.init(), .init()))), .post, "/calendar/v3/freeBusy"),
        (.users(.me(.settings(.get(.init(setting: "timezone", .init()))))), .get, "/calendar/v3/users/me/settings/timezone"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Calendar.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Calendar.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Calendar.API.Laws.reads(call))
    }
}
