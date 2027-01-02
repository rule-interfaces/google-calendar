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

    @Test
    func `each nested interface reads back a call through its own router`() throws {
        #expect(try Google.Calendar.API.Calendars.Laws.reads(.clear(.init(calendarId: "x"))))
        #expect(try Google.Calendar.API.Calendars.Acl.Laws.reads(.delete(.init(calendarId: "x", ruleId: "x"))))
        #expect(try Google.Calendar.API.Calendars.Acl.Watch.Laws.reads(.create(.init(calendarId: "x", .init(), .init()))))
        #expect(try Google.Calendar.API.Calendars.Events.Laws.reads(.list(.init(calendarId: "x", .init()))))
        #expect(try Google.Calendar.API.Calendars.Events.Import.Laws.reads(.create(.init(calendarId: "x", .init(), .init()))))
        #expect(try Google.Calendar.API.Calendars.Events.Instances.Laws.reads(.list(.init(calendarId: "x", eventId: "x", .init()))))
        #expect(try Google.Calendar.API.Calendars.Events.QuickAdd.Laws.reads(.create(.init(calendarId: "x", .init(text: "x")))))
        #expect(try Google.Calendar.API.Calendars.Events.Watch.Laws.reads(.create(.init(calendarId: "x", .init(), .init()))))
        #expect(try Google.Calendar.API.Channels.Laws.reads(.stop(.create(.init(.init())))))
        #expect(try Google.Calendar.API.Channels.Stop.Laws.reads(.create(.init(.init()))))
        #expect(try Google.Calendar.API.Colors.Laws.reads(.get(.init(.init()))))
        #expect(try Google.Calendar.API.FreeBusy.Laws.reads(.query(.init(.init(), .init()))))
        #expect(try Google.Calendar.API.Users.Laws.reads(.me(.calendarList(.delete(.init(calendarId: "x"))))))
        #expect(try Google.Calendar.API.Users.Me.Laws.reads(.calendarList(.delete(.init(calendarId: "x")))))
        #expect(try Google.Calendar.API.Users.Me.CalendarList.Laws.reads(.delete(.init(calendarId: "x"))))
        #expect(try Google.Calendar.API.Users.Me.CalendarList.Watch.Laws.reads(.create(.init(.init(), .init()))))
        #expect(try Google.Calendar.API.Users.Me.Settings.Laws.reads(.list(.init(.init()))))
        #expect(try Google.Calendar.API.Users.Me.Settings.Watch.Laws.reads(.create(.init(.init(), .init()))))
    }
}
