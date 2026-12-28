public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar.Events {
    public struct Import: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar.Events {
    public var `import`: Google.Calendar.Path.Calendar.Events.Import { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Events.Import {
    public func create(
        _ query: GoogleCalendarContracts.API.Calendars.Events.Import.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.`import`.create(calendarId: self.calendarId, query, request)
    }
}
