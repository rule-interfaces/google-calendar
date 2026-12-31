public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar.Events {
    public struct QuickAdd: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar.Events {
    public var quickAdd: Google.Calendar.Path.Calendar.Events.QuickAdd { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Events.QuickAdd {
    public func create(
        text: String,
        sendNotifications: Bool? = nil,
        sendUpdates: GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery.SendUpdates? = nil,
        fields: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.quickAdd.create(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery(text: text, sendNotifications: sendNotifications, sendUpdates: sendUpdates, fields: fields)
        )
    }
}
