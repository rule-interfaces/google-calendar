import Byte
import Google_Calendar
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Testing

@Suite struct `Google.Calendar Tests` {}

extension `Google.Calendar Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Calendar.Path {
        Google.Calendar.Path(
            Google.Calendar.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `an event that starts on a date is read, written and read again`() throws {
        let event = try Google.Calendar.Event(jsonString: #"{"start": {"date": "2027-01-01"}, "end": {"date": "2027-01-02"}}"#)
        #expect(event.start?.date?.value != nil)
        #expect(event.start?.date?.text == "2027-01-01")
        #expect(event.start?.dateTime == nil)
        let again = try Google.Calendar.Event.coder.parse(json: try Google.Calendar.Event.coder.json(event))
        #expect(again == event)
    }

    @Test
    func `an event that starts at a time keeps its offset and its zone`() throws {
        let event = try Google.Calendar.Event(
            jsonString: """
                {"start": {"dateTime": "2027-01-01T09:30:00+01:00", "timeZone": "Europe/Amsterdam"},
                 "attendees": [{"email": "ada@example.com", "responseStatus": "accepted"}]}
                """
        )
        #expect(event.start?.dateTime?.value != nil)
        #expect(event.start?.dateTime?.text == "2027-01-01T09:30:00+01:00")
        #expect(event.start?.timeZone == "Europe/Amsterdam")
        #expect(event.start?.date == nil)
        #expect(event.attendees?.first?.email == "ada@example.com")
        let again = try Google.Calendar.Event.coder.parse(json: try Google.Calendar.Event.coder.json(event))
        #expect(again == event)
    }

    @Test
    func `the free and busy times of a calendar are asked for and read`() async throws {
        let calendar = Self.answering(
            .ok,
            """
            {"calendars": {"ada@example.com": {"busy": [{"start": "2027-01-01T09:00:00Z", "end": "2027-01-01T10:00:00Z"}]}}}
            """
        )
        let reply = try await calendar.freeBusy.query(
            items: [.init(id: "ada@example.com")],
            timeMax: .init(text: "2027-01-02T00:00:00Z"),
            timeMin: .init(text: "2027-01-01T00:00:00Z")
        )
        #expect(reply.calendars?["ada@example.com"]?.busy?.first?.start?.value != nil)
    }
}
