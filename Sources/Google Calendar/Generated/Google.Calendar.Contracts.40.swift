public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar.Events {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar.Events {
    public var watch: Google.Calendar.Path.Calendar.Events.Watch { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Events.Watch {
    public func create(
        _ query: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.calendars.events.watch.create(calendarId: self.calendarId, query, request)
    }
}
