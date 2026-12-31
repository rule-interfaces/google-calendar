public import Google_Calendar_Types

extension Google.Calendar.Path {
    public struct Calendars: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path {
    public var calendars: Google.Calendar.Path.Calendars { .init(contract: contract) }
}

extension Google.Calendar.Path.Calendars {
    public func create(
        fields: String? = nil,
        autoAcceptInvitations: Bool? = nil,
        conferenceProperties: Google.Calendar.ConferenceProperties? = nil,
        dataOwner: String? = nil,
        description: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        labelProperties: Google.Calendar.LabelProperties? = nil,
        location: String? = nil,
        summary: String? = nil,
        timeZone: String? = nil,
        workingHours: GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar {
        try await self.contract.calendars.create(
            GoogleCalendarContracts.API.Calendars.Request.CreateQuery(fields: fields),
            GoogleCalendarContracts.API.Calendars.Request.Create(
                autoAcceptInvitations: autoAcceptInvitations,
                conferenceProperties: conferenceProperties,
                dataOwner: dataOwner,
                description: description,
                etag: etag,
                id: id,
                kind: kind,
                labelProperties: labelProperties,
                location: location,
                summary: summary,
                timeZone: timeZone,
                workingHours: workingHours
            )
        )
    }
}
