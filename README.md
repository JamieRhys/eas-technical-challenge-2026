# eas-technical-challenge-2026

### What I built and why

1. The app:

After quite a bit of deliberation, I shortlisted the following ideas:

* A simple, easy to use weather app
- A simple YouTube to MP3 downloader
- A simple To Do type app

I figured that the To Do app was something that most people have done in the past and was a little too simple and easy to create. I wanted a little more of a challenge as the assignments title shows. This left either the weather app or the YouTube to MP3 downloader. Although I'm very interested in creating the latter, I realised that in order to get it to work, the end user would have to not only build and run the project, but also download my intended Third-Party command-line application such as `yt-dlp` which, not everyone is happy to do. Because of that point alone, it ruled out the downloader as the chosen project.

As such, I chose the weather app. Mainly because it provided an opportunity to not only create a UI providing a way for the user to input a city, but also work with API's to gather the data and manipulate it into something clear and concise for said user. 

2. The language:

Because I'm trying to create a cross-plaform desktop based application, I need a language (and GUI stack) that's easy and quick to prototype, but powerful enough to do what I need quickly. I've chosen Swift and [SwiftCrossUI](https://swiftcrossui.dev/) (SCUI) as the GUI.

3. The Weather API:

With the weather API, I had quite a bit of choice. I could either go for something like [OpenWeather](https://openweathermap.org/api?googsrc=ai-uk), Google Maps Platform's [Weather API](https://developers.google.com/maps/documentation/weather?googsrc=ai-uk), [Met Office](https://datahub.metoffice.gov.uk/docs/f/category/map-images/type/map-images/api-documentation?googsrc=ai-uk) and so on. The list is endless. However, these have one thing in common - they need an API key to access their data. This requires me (or the user) to sign up for an account with the provider, acquire a key and then provide it to the application. In an ideal world, I would prefer not to have to do this. Because of this, I started looking at key-less API's. A truely "free" account-less and key-less provider is [Open-Mateo](https://datahub.metoffice.gov.uk/docs/f/category/map-images/type/map-images/api-documentation?googsrc=ai-uk). I chose this one so that there is no need to deal with signing up to it, either myself of the end user. However, it does have a limit of 10,000 API calls per day for free. This should be more than enough to test with and show you the functionality of the app.

> [!IMPORTANT] 
> The Weather API is limited to 10,000 API calls per day. 

### How to run the project

In order to build the project, you need to have [Swift Bundler](https://github.com/moreSwift/swift-bundler?tab=readme-ov-file#installation-) installed. In order to do this, please run the following:

* macOS/Linux:
`curl -fsSL https://sbun.dev/install.sh | sh`
* Windows:
`powershell -c "irm sbun.dev/install.ps1|iex"`

Once installed, please run the following:
`mint install moreSwift/swift-bundler@main

That will install the backend packages needed to run the project.

Once the repo has been downloaded, cd into the `WeatherAppDemo` directory and run the following command:
`swift-bundler run`

The app window should then open once all dependencies and packages have been downloaded and compiled.

### How the app works

The app works by requesting location data for an initial city (in this case "Cardiff"). It then generates the URL containing the request and sends it. It then waits for a response from the `Open-Meteo` API, either through the `OpenMeteoSdk` or my own built `URLSession` network stack (though this is very primitive). Once it receives the data - good or bad - it then passes it back to the caller through a use case. If good, it extracts the coordinates for the location and makes another request for the weather data, going through the same process again. 

Once it has all of the information it needs, it then maps that information into data appropriate for the UI to display. The user is then presented with the option (through a search box) to look at a different city within the world. See below for a recording of this happening:

https://github.com/user-attachments/assets/a7d164e1-0613-42e9-8356-35f890191b07

### What I would improve with more time

There is a lot I would improve if I had more time. Here's a list of those things:

* Implement a design system to improve the look and feel of the app
- Build a more robust error handling system that's easier to use.
- Make the project modular which would improve separation of concerns as I can then add module specific code that's hidden from other modules.
- Testing! I would add a full testing suite to ensure the code worked prior to release and prevent feature regression.
- Implement String catalogues to allow for localisation. This also includes providing an option to change how the data is presented. (e.g. mph instead of km/h, or Fahrenheit instead of Celcius). 
- A little more specific, I would implement an overlay for the search bar to show potential location suggestions which can be clicked and populate the data.
- I would also implement Text that can be dynamic to either "static" text (where the data is already there to be displayed) or show a "loading bar" when it's being retrieved to show the user something is happening.
### Anything else

Nothing further.
