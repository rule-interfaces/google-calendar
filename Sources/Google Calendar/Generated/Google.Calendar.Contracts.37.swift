public import Coder
public import Google_Calendar_Types
public import IETF_RFC_3339

extension Google.Calendar.Path.Calendar {
    public struct Events: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar {
    public var events: Google.Calendar.Path.Calendar.Events { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Events {
    public func list(
        alwaysIncludeEmail: Bool? = nil,
        eventTypes: [GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery.EventTypes]? = nil,
        iCalUid: String? = nil,
        maxAttendees: Int32? = nil,
        maxResults: Int32? = nil,
        orderBy: GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery.OrderBy? = nil,
        pageToken: String? = nil,
        privateExtendedProperty: [String]? = nil,
        q: String? = nil,
        sharedExtendedProperty: [String]? = nil,
        showDeleted: Bool? = nil,
        showHiddenInvitations: Bool? = nil,
        singleEvents: Bool? = nil,
        syncToken: String? = nil,
        timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeZone: String? = nil,
        updatedMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fields: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Events {
        try await self.contract.calendars.events.list(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery(
                alwaysIncludeEmail: alwaysIncludeEmail,
                eventTypes: eventTypes,
                iCalUid: iCalUid,
                maxAttendees: maxAttendees,
                maxResults: maxResults,
                orderBy: orderBy,
                pageToken: pageToken,
                privateExtendedProperty: privateExtendedProperty,
                q: q,
                sharedExtendedProperty: sharedExtendedProperty,
                showDeleted: showDeleted,
                showHiddenInvitations: showHiddenInvitations,
                singleEvents: singleEvents,
                syncToken: syncToken,
                timeMax: timeMax,
                timeMin: timeMin,
                timeZone: timeZone,
                updatedMin: updatedMin,
                fields: fields
            )
        )
    }

    public func create(
        conferenceDataVersion: Int32? = nil,
        eventLabelVersion: Int32? = nil,
        maxAttendees: Int32? = nil,
        sendNotifications: Bool? = nil,
        sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.CreateQuery.SendUpdates? = nil,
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
        creator: GoogleCalendarContracts.API.Calendars.Events.Request.Create.Creator? = nil,
        description: String? = nil,
        end: Google.Calendar.EventDateTime? = nil,
        endTimeUnspecified: Bool? = nil,
        etag: String? = nil,
        eventLabelId: String? = nil,
        eventType: String? = nil,
        extendedProperties: GoogleCalendarContracts.API.Calendars.Events.Request.Create.ExtendedProperties? = nil,
        focusTimeProperties: Google.Calendar.EventFocusTimeProperties? = nil,
        gadget: GoogleCalendarContracts.API.Calendars.Events.Request.Create.Gadget? = nil,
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
        organizer: GoogleCalendarContracts.API.Calendars.Events.Request.Create.Organizer? = nil,
        originalStartTime: Google.Calendar.EventDateTime? = nil,
        outOfOfficeProperties: Google.Calendar.EventOutOfOfficeProperties? = nil,
        privateCopy: Bool? = nil,
        recurrence: [String]? = nil,
        recurringEventId: String? = nil,
        reminders: GoogleCalendarContracts.API.Calendars.Events.Request.Create.Reminders? = nil,
        sequence: Int32? = nil,
        source: GoogleCalendarContracts.API.Calendars.Events.Request.Create.Source? = nil,
        start: Google.Calendar.EventDateTime? = nil,
        status: String? = nil,
        summary: String? = nil,
        transparency: String? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: String? = nil,
        workingLocationProperties: Google.Calendar.EventWorkingLocationProperties? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.create(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Events.Request.CreateQuery(
                conferenceDataVersion: conferenceDataVersion,
                eventLabelVersion: eventLabelVersion,
                maxAttendees: maxAttendees,
                sendNotifications: sendNotifications,
                sendUpdates: sendUpdates,
                supportsAttachments: supportsAttachments,
                fields: fields
            ),
            GoogleCalendarContracts.API.Calendars.Events.Request.Create(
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
}
