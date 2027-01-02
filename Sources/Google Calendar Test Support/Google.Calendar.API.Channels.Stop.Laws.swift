public import Google_Calendar

extension Google.Calendar.API.Channels.Stop {
    public enum Laws {}
}

extension Google.Calendar.API.Channels.Stop.Laws {
    public static func reads(_ call: Google.Calendar.API.Channels.Stop.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Channels.Stop.router)
    }
}
