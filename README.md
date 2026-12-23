# AgoraRtm

This Flutter plugin is a wapper for [Agora RTM SDK](https://docs.agora.io/en).

<p align="center">
    <a href="https://pub.dev/packages/agora_rtm"><img src="https://img.shields.io/pub/likes/agora_rtm?logo=dart" alt="Pub.dev likes"/></a>
    <a href="https://pub.dev/packages/agora_rtm" alt="Pub.dev popularity"><img src="https://img.shields.io/pub/popularity/agora_rtm?logo=dart"/></a>
    <a href="https://pub.dev/packages/agora_rtm"><img src="https://img.shields.io/pub/points/agora_rtm?logo=dart" alt="Pub.dev points"/></a><br/>
    <a href="https://pub.dev/packages/agora_rtm"><img src="https://img.shields.io/pub/v/agora_rtm.svg" alt="latest version"/></a>
    <a href="https://pub.dev/packages/agora_rtm"><img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue?logo=flutter" alt="Platform"/></a>
    <a href="./LICENSE"><img src="https://img.shields.io/github/license/AgoraIO/Agora-Flutter-RTM-SDK?color=lightgray" alt="License"/></a>
    <a href="https://www.agora.io/en/join-slack/">
        <img src="https://img.shields.io/badge/slack-@RTE%20Dev-blue.svg?logo=slack" alt="RTE Dev Slack Link"/>
    </a>
</p>


Agora.io provides building blocks for you to add real-time messaging through a simple and powerful SDK. You can integrate the Agora RTM SDK to enable real-time messaging in your own application quickly.

> NOTE: The `main` branch is major update base on the Agora RTM SDK 2.x, which introduces some break changes. previous releases please see the following branches(the version < 2.x): 
>
> - [1.x](https://github.com/AgoraIO-Extensions/Agora-Flutter-RTM-SDK/tree/master)

## Usage

To use this plugin, add `agora_rtm` as a [dependency in your pubspec.yaml file](https://flutter.io/platform-plugins/).

## iOS dependency managers

The plugin supports CocoaPods and Swift Package Manager. Both use Agora RTM 2.3.1 and Iris RTM 2.3.1, the same versions as Android. Swift Package Manager requires iOS 13.0 or later.

With CocoaPods, add the Agora spec source to the top of your `ios/Podfile`. The 2.3.1 pods are not on the CocoaPods CDN:

```ruby
source 'https://download.agora.io/cocoapods/'
source 'https://cdn.cocoapods.org/'
```

With Swift Package Manager, AOSL comes from the `AgoraInfra_iOS` package, which `AgoraRtcEngine_iOS` also uses. It resolves to the newest 1.x release from 1.3.5. To stay on 1.3.5, add `https://github.com/AgoraIO/AgoraInfra_iOS.git` to your Xcode project with the exact version 1.3.5.

## Getting Started

* See the [example](example) directory for a sample app using AgoraRtm.

## Feedback

If you have any problems or suggestions regarding the sample projects, feel free to file an [issue](https://github.com/AgoraIO-Extensions/Agora-Flutter-RTM-SDK/issues) OR pull request.

For urgent issues, please submit a ticket to [Agora Support](https://www.agora.io/en/customer-support/) to receive a timely response.

## How to contribute

To help work on this sdk, see our [contributor guide](https://github.com/AgoraIO/Flutter-RTM/blob/master/CONTRIBUTING.md).
