public import Google_Calendar_Types

extension Google.Calendar.Path {
    public struct Calendar: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path {
    public func calendar(_ calendarId: String) -> Google.Calendar.Path.Calendar { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar {
    public func clear() async throws(Google.Calendar.Failure) { try await self.contract.calendars.clear(calendarId: self.calendarId) }

    public func get(fields: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar {
        try await self.contract.calendars.get(calendarId: self.calendarId, GoogleCalendarContracts.API.Calendars.Request.GetQuery(fields: fields))
    }

    public func replace(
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
        workingHours: GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar {
        try await self.contract.calendars.replace(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Request.ReplaceQuery(fields: fields),
            GoogleCalendarContracts.API.Calendars.Request.Replace(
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

    public func update(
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
        workingHours: GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Calendar {
        try await self.contract.calendars.update(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Request.UpdateQuery(fields: fields),
            GoogleCalendarContracts.API.Calendars.Request.Update(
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

    public func delete() async throws(Google.Calendar.Failure) { try await self.contract.calendars.delete(calendarId: self.calendarId) }

    public func transferOwnership(newDataOwner: String, useAdminAccess: Bool) async throws(Google.Calendar.Failure) {
        try await self.contract.calendars.transferOwnership(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Request.TransferOwnershipQuery(newDataOwner: newDataOwner, useAdminAccess: useAdminAccess)
        )
    }
}
