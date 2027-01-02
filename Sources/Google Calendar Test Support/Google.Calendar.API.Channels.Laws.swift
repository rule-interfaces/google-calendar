public import Google_Calendar

extension Google.Calendar.API.Channels {
    public enum Laws {}
}

extension Google.Calendar.API.Channels.Laws {
    public static func reads(_ call: Google.Calendar.API.Channels.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Channels.router)
    }
}
