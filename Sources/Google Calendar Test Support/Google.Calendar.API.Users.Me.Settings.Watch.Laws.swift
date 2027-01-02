public import Google_Calendar

extension Google.Calendar.API.Users.Me.Settings.Watch {
    public enum Laws {}
}

extension Google.Calendar.API.Users.Me.Settings.Watch.Laws {
    public static func reads(_ call: Google.Calendar.API.Users.Me.Settings.Watch.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Users.Me.Settings.Watch.router)
    }
}
