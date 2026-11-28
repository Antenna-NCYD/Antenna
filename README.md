# Antenna

## About / Elevator pitch

First started as a University project, Antenna is a project that aims to provide text and audio communication in a P2P communication.

It uses Flutter as the UI and rust as the backend, and is supported on Android, iOS, macOS, Windows, and Linux.

The project is still in its early stages of development, there still may be issues and bugs.

## Our goal

We want to provide a free and open alternative to other messaging application. 

Indeed, some of these applications and tools are locked behind a registration process where you have to give out your personal information.
In a lot of cases, these personal information (such as your name, email, phone number, gender, ethnicity, postal code, etc) are either sold or leaked to a third party.
These services are also used to track you and your activities.
Sometimes, in order to have a better service, you have to pay for it.

With Antenna, you can communicate with your friends and family without giving out your personal information (except your IP address which can be seen by your peers if they monitor their network).

We believe that such a service should be open, free and decentralized.

## How to build and install

As for now, there isn't a way to install the project from an app store, package manager or from git releases.

### How to build

#### Dependencies

- [Rust](https://www.rust-lang.org/tools/install)
- [Cargo](https://doc.rust-lang.org/cargo/getting-started/installation.html)
- [Flutter](https://flutter.dev/docs/get-started/install)
- [Android Studio](https://developer.android.com/studio) for building for android
- xcode command line tools for building for iOS and macOS.

#### Build

1. Run the following command in the root directory of the project:

```bash
flutter build <your desired platform> --release
```

2. The build artifacts will be located in the `build` directory.

## How to contribute and guidelines

We welcome contributions from anyone who is interested in improving Antenna.

The main contributors have a periodic meeting to discuss the project's roadmap, review pull requests, and refine issues.

## Licence

As stated in the [LICENSE](LICENSE.md), this project is licensed under the GPLv3 license.

This logo and associated branding assets are licensed under the
[Creative Commons Attribution-ShareAlike 4.0 International License](https://creativecommons.org/licenses/by-sa/4.0/).
