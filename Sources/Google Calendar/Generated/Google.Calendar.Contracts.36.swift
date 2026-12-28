public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar.Acl {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar.Acl {
    public var watch: Google.Calendar.Path.Calendar.Acl.Watch { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Acl.Watch {
    public func create(
        _ query: GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.calendars.acl.watch.create(calendarId: self.calendarId, query, request)
    }
}
