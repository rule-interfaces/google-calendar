public import Google_Calendar

extension Google.Calendar.API.Calendars.Events.QuickAdd {
    public enum Laws {}
}

extension Google.Calendar.API.Calendars.Events.QuickAdd.Laws {
    public static func reads(_ call: Google.Calendar.API.Calendars.Events.QuickAdd.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Calendars.Events.QuickAdd.router)
    }
}
