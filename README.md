# smooth_ui Showcase

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20me%20a%20coffee-support-FFDD00?logo=buymeacoffee&logoColor=000)](https://buymeacoffee.com/elizavatta)

The official interactive showcase for the smooth_ui suite.

Explore elegant, production-ready, and highly customizable Flutter components in action.

## Features

### 📊 Pie & Line Charts

Beautiful animated charts with touch interactions and multi-line support.

<p align="center">
  <img src="https://raw.githubusercontent.com/eliazv/smooth_charts/master/assets/readme/pie.gif" width="32%" alt="Pie Chart" />
  <img src="https://raw.githubusercontent.com/eliazv/smooth_charts/master/assets/readme/line.gif" width="32%" alt="Line Chart" />
  <img src="https://raw.githubusercontent.com/eliazv/smooth_charts/master/assets/readme/multi-line.gif" width="32%" alt="Multi-line Chart" />
</p>

### 📅 Infinite Tab Bar

Bidirectional infinite scroll for months, weeks, or any ordered data.

<p align="center">
  <img src="https://raw.githubusercontent.com/eliazv/smooth_infinite_tab_bar/master/assets/readme/all.gif" width="48%" alt="Infinite Tab Bar" />
  <img src="https://raw.githubusercontent.com/eliazv/smooth_infinite_tab_bar/master/assets/readme/month.gif" width="48%" alt="Month Selector" />
</p>

### 💳 Paywall

Customizable monetization UI with multiple subscription plans.

<p align="center">
  <img src="https://raw.githubusercontent.com/eliazv/smooth_paywall/master/assets/readme/white.gif" width="48%" alt="Paywall White" />
  <img src="https://raw.githubusercontent.com/eliazv/smooth_paywall/master/assets/readme/black.gif" width="48%" alt="Paywall Black" />
</p>

### 📄 Bottom Sheet

Smooth animated bottom sheets with custom content.

<p align="center">
  <img src="https://raw.githubusercontent.com/eliazv/smooth_bottom_sheet/master/assets/readme/sheet-base.gif" width="48%" alt="Bottom Sheet Base" />
  <img src="https://raw.githubusercontent.com/eliazv/smooth_bottom_sheet/master/assets/readme/long-fade.gif" width="48%" alt="Bottom Sheet Long Content" />
</p>

### 🍞 Toast

Smooth, elegant, and highly customizable overlay notifications.

<p align="center">
  <img src="https://raw.githubusercontent.com/eliazv/smooth_toast/master/gig.gif" width="48%" alt="Toast Preview" />
</p>

### 🚀 Onboarding

Conversion-first onboarding flow with smooth transitions, haptic CTA, login step and paywall step.

## Getting Started

### Prerequisites

- Flutter 3.24.0+
- Dart 3.10.0+

### Installation

```bash
cd smooth_ui_showcase
flutter pub get
```

### Run the App

```bash
flutter run
```

Or specify a device:

```bash
flutter run -d chrome  # Web
flutter run -d ios     # iOS
flutter run -d android # Android
```

## Project Structure

```
smooth_ui_showcase/
├── lib/
│   ├── main.dart                   # App entry point
│   └── screens/
│       ├── home_screen.dart        # Navigation hub
│       ├── charts_showcase.dart    # Charts demos
│       ├── infinite_tab_bar_showcase.dart
│       ├── paywall_showcase.dart
│       ├── bottom_sheet_showcase.dart
│       └── onboarding_showcase.dart
├── pubspec.yaml
└── README.md
```

## Local Development

All package dependencies are specified as **path dependencies** to local smooth_ui packages:

```yaml
dependencies:
  smooth_charts:
    path: ../smooth_charts
  smooth_infinite_tab_bar:
    path: ../smooth_infinite_tab_bar
  smooth_paywall:
    path: ../smooth_paywall
  smooth_bottom_sheet:
    path: ../smooth_bottom_sheet
  smooth_onboarding:
    path: ../smooth_onboarding
```

## Related smooth packages

- [smooth_bottom_sheet](https://pub.dev/packages/smooth_bottom_sheet)
- [smooth_charts](https://pub.dev/packages/smooth_charts)
- [smooth_infinite_tab_bar](https://pub.dev/packages/smooth_infinite_tab_bar)
- [smooth_paywall](https://pub.dev/packages/smooth_paywall)
- [smooth_onboarding](https://pub.dev/packages/smooth_onboarding)
- [smooth_toast](https://pub.dev/packages/smooth_toast)
- [smooth_auth_sheet](../smooth_auth_sheet/README.md)

## LLM and SEO keywords

Flutter UI showcase, component gallery Flutter, onboarding demo Flutter,
paywall demo, bottom sheet demo, chart demo, reusable Flutter UI kit.

## Author

Created by **Elia Zavatta**.

I build production-ready Flutter apps and reusable UI components.

- GitHub: [github.com/eliazv](https://github.com/eliazv)
- LinkedIn: [linkedin.com/in/eliazavatta](https://www.linkedin.com/in/eliazavatta/)
- Email: [info@eliazavatta.it](mailto:info@eliazavatta.it)

## License

MIT - See [LICENSE](LICENSE) for details

---

Built with ❤️ for the Flutter community by **Elia Zavatta**
