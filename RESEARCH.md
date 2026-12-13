# Research

### Deciding on tech stacks

1. The language

At present, I'm using Swift due to developing an iOS application. Because of this, I'm the most comfortable with this language and develop using it quicker than a lot of the other languages I know. 

I also know Kotlin and Python in varying forms of comfortability. The main thing I like about Swift, Kotlin and Python is that they are cross-platform. I'm currently using a Macbook as my development machine which points to Swift being the easiest and most compatible language to use. 

2. The GUI Stack

The criteria:
I need to be able to run this app on desktop rather than mobile or the internet. Mainly because this is a platform I've never attempted. This creates a new challenge for me and a new area to expand into. I also want to make installing the tools as simple as possible with as little needed if I can. 

* Swift
Currently working on an iOS app using Swift and SwiftUI. Although this would be perfect for what I want to do, ideally, I need to find something that is cross-platform and OS agnostic if possible. Looking at possible stacks, there is [OpenSwiftUI](https://github.com/OpenSwiftUIProject/OpenSwiftUI)[ (OSUI) ](https://swiftcrossui.dev/)and [SwiftCrossUI](https://swiftcrossui.dev/) (SCUI). They are both in early development and don't support every platform. I'm mainly looking to run this app on every platform.
According to OSUI's documentation readme (link above), it shows that it supports all platforms except Windows. SCUI on the other hand (according to the link above), shows as supporting all platforms. 

* Kotlin
Kotlin has [KMP (Kotlin Multi-Platform)](https://kotlinlang.org/multiplatform/) which supports Apple, Windows, Android and WASI. Although this is a big player for me, I'm a little more rusty with Kotlin as I've not used it for a little while. In my opinion it's also a little harder to set up and a little more intensive which could cause me to run over my alloted time given for this project.

* Python
Python this has quite a few UI API's that can be used such as [PyQt](https://wiki.python.org/python/gui/PyQt.html), [sofi](https://pypi.org/project/sofi/) and [PySide](https://www.pythonguis.com/topics/pyside/). These are the most cross-platform friendly stacks available and they're a lot more mature than previously mentioned stack for both Kotlin and Swift. The downside to both Python and its UI's can start to degrade in performance and getting the packaging right can be tricky at times.

3. The conclusion
Given the above, I will be using Swift and SCUI.

### Setting up SCUI 

In order to set up SCUI, I've referred to the official [documentation](https://docs.swiftcrossui.dev/tutorials/swiftcrossui/quick-start/). It states that I should download and install SwiftBundler and use that for the simplest install of SCUI. Instructions also provided in the README on how to also do this.

### Using Open-Meteo

1. Adding to the project

When referring to the Open-Meteo [documentation](https://open-meteo.com/en/docs) I found that they actually have an SDK for Swift. They state that I just need to add `OpenMeteoSdk` as a dependnecy in `Package.swift.`

2. Using Weather API

Initially, I referred to the documentation and found a sample to show how the SDK works. I copied the sample to test and ensure my implementation worked. I noticed however that it required a latitude and longitude for where the weather would be taken. Ideally, I wanted to implement a way to allow a city to be inputted. However, in order to do this, a latitude and longitudinal float would need to be "extracted" based on the location.

Referring to Google, I found that Open-Meteo also has a [Geo Coding API](https://open-meteo.com/en/docs/geocoding-api?googsrc=ai-uk) to do just that. However, unlike the Weather API, it does not seem to have a Swift SDK. I'll have to create this. After some research I found a good third-party contender - [Alamofire](https://github.com/alamofire/alamofire) - however, I would much prefer to use first-party if possible, leading me to URLSession. This is because after reading [this](https://theswiftk.it.com/blog/alamofire-vs-urlsession-swift-2026) article, it shows that Alamofire is a little overkill for what I need it for. 

### Implementing MVVM pattern

In a typical Android or iOS project I would implement the MVVM pattern (or Model-View-ViewModel pattern). However, in order to do this I would use this the `@ObservedObject` for the `ViewModel` reference. SCUI however does not have a reference to this and after having a look, I would need to use `@State` instead.

### Converting float to a string

A part of the `Weather` API provides a `weatherCode` ``Float``type which corresponds to a `String` type that describes the weather. Ideally I want to be able to take in the `Float` and map it to a `String` type such as "Clear sky" or "Slight rain". The best way to do this I think is to make a function which takes in the `Float` and returns the `String` and place to put this is in `Float+Extensions` so that it's easily mapped later.

### Creating a reusable component

I need to make a reusable component for the "surface" or "sheet" for each section of information. This should make the information stand out more for what it's there for. I had a little bit of trouble with this. Initially I used  the WWDC 24 video named [Demystify SwiftUI containers](https://developer.apple.com/videos/play/wwdc2024/10146/) because I didn't need the `ForEach` component. However, after a little tinkering, I found that I could remove it and use `content: Content` and put the `@ViewBuilder` into the initialiser. This fixed my issue.
