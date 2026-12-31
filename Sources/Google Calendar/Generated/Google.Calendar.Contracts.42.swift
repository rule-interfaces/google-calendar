public import Coder
public import Google_Calendar_Types
public import IETF_RFC_3339

extension Google.Calendar.Path.Calendar {
    public struct Event: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
        package let eventId: String
    }
}

extension Google.Calendar.Path.Calendar {
    public func event(_ eventId: String) -> Google.Calendar.Path.Calendar.Event { .init(contract: contract, calendarId: calendarId, eventId: eventId) }
}

extension Google.Calendar.Path.Calendar.Event {
    public func get(alwaysIncludeEmail: Bool? = nil, maxAttendees: Int32? = nil, timeZone: String? = nil, fields: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.get(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.GetQuery(alwaysIncludeEmail: alwaysIncludeEmail, maxAttendees: maxAttendees, timeZone: timeZone, fields: fields)
        )
    }

    public func replace(
        alwaysIncludeEmail: Bool? = nil,
        conferenceDataVersion: Int32? = nil,
        eventLabelVersion: Int32? = nil,
        maxAttendees: Int32? = nil,
        sendNotifications: Bool? = nil,
        sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.ReplaceQuery.SendUpdates? = nil,
        supportsAttachments: Bool? = nil,
        fields: String? = nil,
        anyoneCanAddSelf: Bool? = nil,
        attachments: [Google.Calendar.EventAttachment]? = nil,
        attendees: [Google.Calendar.EventAttendee]? = nil,
        attendeesOmitted: Bool? = nil,
        birthdayProperties: Google.Calendar.EventBirthdayProperties? = nil,
        colorId: String? = nil,
        conferenceData: Google.Calendar.ConferenceData? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creator: GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Creator? = nil,
        description: String? = nil,
        end: Google.Calendar.EventDateTime? = nil,
        endTimeUnspecified: Bool? = nil,
        etag: String? = nil,
        eventLabelId: String? = nil,
        eventType: String? = nil,
        extendedProperties: GoogleCalendarContracts.API.Calendars.Events.Request.Replace.ExtendedProperties? = nil,
        focusTimeProperties: Google.Calendar.EventFocusTimeProperties? = nil,
        gadget: GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Gadget? = nil,
        guestsCanInviteOthers: Bool? = nil,
        guestsCanModify: Bool? = nil,
        guestsCanSeeOtherGuests: Bool? = nil,
        hangoutLink: String? = nil,
        htmlLink: String? = nil,
        iCalUid: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        location: String? = nil,
        locked: Bool? = nil,
        organizer: GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Organizer? = nil,
        originalStartTime: Google.Calendar.EventDateTime? = nil,
        outOfOfficeProperties: Google.Calendar.EventOutOfOfficeProperties? = nil,
        privateCopy: Bool? = nil,
        recurrence: [String]? = nil,
        recurringEventId: String? = nil,
        reminders: GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Reminders? = nil,
        sequence: Int32? = nil,
        source: GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Source? = nil,
        start: Google.Calendar.EventDateTime? = nil,
        status: String? = nil,
        summary: String? = nil,
        transparency: String? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: String? = nil,
        workingLocationProperties: Google.Calendar.EventWorkingLocationProperties? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.replace(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.ReplaceQuery(
                alwaysIncludeEmail: alwaysIncludeEmail,
                conferenceDataVersion: conferenceDataVersion,
                eventLabelVersion: eventLabelVersion,
                maxAttendees: maxAttendees,
                sendNotifications: sendNotifications,
                sendUpdates: sendUpdates,
                supportsAttachments: supportsAttachments,
                fields: fields
            ),
            GoogleCalendarContracts.API.Calendars.Events.Request.Replace(
                anyoneCanAddSelf: anyoneCanAddSelf,
                attachments: attachments,
                attendees: attendees,
                attendeesOmitted: attendeesOmitted,
                birthdayProperties: birthdayProperties,
                colorId: colorId,
                conferenceData: conferenceData,
                created: created,
                creator: creator,
                description: description,
                end: end,
                endTimeUnspecified: endTimeUnspecified,
                etag: etag,
                eventLabelId: eventLabelId,
                eventType: eventType,
                extendedProperties: extendedProperties,
                focusTimeProperties: focusTimeProperties,
                gadget: gadget,
                guestsCanInviteOthers: guestsCanInviteOthers,
                guestsCanModify: guestsCanModify,
                guestsCanSeeOtherGuests: guestsCanSeeOtherGuests,
                hangoutLink: hangoutLink,
                htmlLink: htmlLink,
                iCalUid: iCalUid,
                id: id,
                kind: kind,
                location: location,
                locked: locked,
                organizer: organizer,
                originalStartTime: originalStartTime,
                outOfOfficeProperties: outOfOfficeProperties,
                privateCopy: privateCopy,
                recurrence: recurrence,
                recurringEventId: recurringEventId,
                reminders: reminders,
                sequence: sequence,
                source: source,
                start: start,
                status: status,
                summary: summary,
                transparency: transparency,
                updated: updated,
                visibility: visibility,
                workingLocationProperties: workingLocationProperties
            )
        )
    }

    public func update(
        alwaysIncludeEmail: Bool? = nil,
        conferenceDataVersion: Int32? = nil,
        eventLabelVersion: Int32? = nil,
        maxAttendees: Int32? = nil,
        sendNotifications: Bool? = nil,
        sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.UpdateQuery.SendUpdates? = nil,
        supportsAttachments: Bool? = nil,
        fields: String? = nil,
        anyoneCanAddSelf: Bool? = nil,
        attachments: [Google.Calendar.EventAttachment]? = nil,
        attendees: [Google.Calendar.EventAttendee]? = nil,
        attendeesOmitted: Bool? = nil,
        birthdayProperties: Google.Calendar.EventBirthdayProperties? = nil,
        colorId: String? = nil,
        conferenceData: Google.Calendar.ConferenceData? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creator: GoogleCalendarContracts.API.Calendars.Events.Request.Update.Creator? = nil,
        description: String? = nil,
        end: Google.Calendar.EventDateTime? = nil,
        endTimeUnspecified: Bool? = nil,
        etag: String? = nil,
        eventLabelId: String? = nil,
        eventType: String? = nil,
        extendedProperties: GoogleCalendarContracts.API.Calendars.Events.Request.Update.ExtendedProperties? = nil,
        focusTimeProperties: Google.Calendar.EventFocusTimeProperties? = nil,
        gadget: GoogleCalendarContracts.API.Calendars.Events.Request.Update.Gadget? = nil,
        guestsCanInviteOthers: Bool? = nil,
        guestsCanModify: Bool? = nil,
        guestsCanSeeOtherGuests: Bool? = nil,
        hangoutLink: String? = nil,
        htmlLink: String? = nil,
        iCalUid: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        location: String? = nil,
        locked: Bool? = nil,
        organizer: GoogleCalendarContracts.API.Calendars.Events.Request.Update.Organizer? = nil,
        originalStartTime: Google.Calendar.EventDateTime? = nil,
        outOfOfficeProperties: Google.Calendar.EventOutOfOfficeProperties? = nil,
        privateCopy: Bool? = nil,
        recurrence: [String]? = nil,
        recurringEventId: String? = nil,
        reminders: GoogleCalendarContracts.API.Calendars.Events.Request.Update.Reminders? = nil,
        sequence: Int32? = nil,
        source: GoogleCalendarContracts.API.Calendars.Events.Request.Update.Source? = nil,
        start: Google.Calendar.EventDateTime? = nil,
        status: String? = nil,
        summary: String? = nil,
        transparency: String? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: String? = nil,
        workingLocationProperties: Google.Calendar.EventWorkingLocationProperties? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.update(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.UpdateQuery(
                alwaysIncludeEmail: alwaysIncludeEmail,
                conferenceDataVersion: conferenceDataVersion,
                eventLabelVersion: eventLabelVersion,
                maxAttendees: maxAttendees,
                sendNotifications: sendNotifications,
                sendUpdates: sendUpdates,
                supportsAttachments: supportsAttachments,
                fields: fields
            ),
            GoogleCalendarContracts.API.Calendars.Events.Request.Update(
                anyoneCanAddSelf: anyoneCanAddSelf,
                attachments: attachments,
                attendees: attendees,
                attendeesOmitted: attendeesOmitted,
                birthdayProperties: birthdayProperties,
                colorId: colorId,
                conferenceData: conferenceData,
                created: created,
                creator: creator,
                description: description,
                end: end,
                endTimeUnspecified: endTimeUnspecified,
                etag: etag,
                eventLabelId: eventLabelId,
                eventType: eventType,
                extendedProperties: extendedProperties,
                focusTimeProperties: focusTimeProperties,
                gadget: gadget,
                guestsCanInviteOthers: guestsCanInviteOthers,
                guestsCanModify: guestsCanModify,
                guestsCanSeeOtherGuests: guestsCanSeeOtherGuests,
                hangoutLink: hangoutLink,
                htmlLink: htmlLink,
                iCalUid: iCalUid,
                id: id,
                kind: kind,
                location: location,
                locked: locked,
                organizer: organizer,
                originalStartTime: originalStartTime,
                outOfOfficeProperties: outOfOfficeProperties,
                privateCopy: privateCopy,
                recurrence: recurrence,
                recurringEventId: recurringEventId,
                reminders: reminders,
                sequence: sequence,
                source: source,
                start: start,
                status: status,
                summary: summary,
                transparency: transparency,
                updated: updated,
                visibility: visibility,
                workingLocationProperties: workingLocationProperties
            )
        )
    }

    public func delete(sendNotifications: Bool? = nil, sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.DeleteQuery.SendUpdates? = nil) async throws(Google.Calendar.Failure) {
        try await self.contract.calendars.events.delete(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.DeleteQuery(sendNotifications: sendNotifications, sendUpdates: sendUpdates)
        )
    }

    public func move(
        destination: String,
        sendNotifications: Bool? = nil,
        sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.MoveQuery.SendUpdates? = nil,
        fields: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.move(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.MoveQuery(destination: destination, sendNotifications: sendNotifications, sendUpdates: sendUpdates, fields: fields)
        )
    }
}
