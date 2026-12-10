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

When referring to the Open-Meteo [documentation](https://open-meteo.com/en/docs) I found that they actually have an SDK for Swift. They state that I just need to add `OpenMeteoSdk` as a dependnecy in `Package.swift.`


