#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Calendar
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.Watch.Create.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.Watch.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.Get.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.Get.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.Replace.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.Replace.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.Update.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.Update.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.Delete.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.Delete.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.List.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.List.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Acl.Create.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Acl.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Import.Create.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Import.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Instances.List.route", expected: 4) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Instances.List.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Create.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Watch.Create.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Watch.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Get.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Get.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Replace.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Replace.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Update.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Update.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Delete.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Delete.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.List.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.List.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Create.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Events.Move.route", expected: 4) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Events.Move.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Clear.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Clear.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Get.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Get.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Replace.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Replace.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Update.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Update.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Delete.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Delete.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.Create.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.Create.route) }
            Self.record("GoogleCalendarContracts.API.Calendars.TransferOwnership.route", expected: 3) { Benchmark.consume(GoogleCalendarContracts.API.Calendars.TransferOwnership.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Create.route", expected: 2) {
                Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Create.route)
            }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.Get.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.Get.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.Replace.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.Replace.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.Update.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.Update.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.Delete.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.Delete.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.List.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.List.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.CalendarList.Create.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.CalendarList.Create.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.Settings.Watch.Create.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.Settings.Watch.Create.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.Settings.Get.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.Settings.Get.route) }
            Self.record("GoogleCalendarContracts.API.Users.Me.Settings.List.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Users.Me.Settings.List.route) }
            Self.record("GoogleCalendarContracts.API.Channels.Stop.Create.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Channels.Stop.Create.route) }
            Self.record("GoogleCalendarContracts.API.Colors.Get.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.Colors.Get.route) }
            Self.record("GoogleCalendarContracts.API.FreeBusy.Query.route", expected: 2) { Benchmark.consume(GoogleCalendarContracts.API.FreeBusy.Query.route) }
        }
    }
#endif
