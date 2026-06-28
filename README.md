# ZoneCoachAI

ZoneCoachAI is an original iPhone and Apple Watch Zone 2 coaching app. It uses HealthKit boundaries, Apple Watch workout scaffolding, and an AI-coaching protocol to help users train consistently without turning every session into a hard effort.

## What Is Built

- iPhone SwiftUI dashboard, coach, history, and settings tabs.
- Apple Watch SwiftUI workout screen with heart-rate zone status and haptic coaching hooks.
- Shared Zone 2 calculator, workout models, HealthKit manager, coaching service protocol, and mock coach.
- Secure backend scaffold in `backend/` so OpenAI calls happen server-side.
- XCTest coverage for the core Zone 2 calculator.
- XcodeGen project configuration for generating a native Xcode project on macOS.

## Generate The Xcode Project

Install XcodeGen on macOS:

```bash
brew install xcodegen
```

Generate and open:

```bash
cd /path/to/ZoneCoachAI
./scripts/bootstrap-macos.sh
open ZoneCoachAI.xcodeproj
```

## Validate On macOS

```bash
xcodebuild test \
  -project ZoneCoachAI.xcodeproj \
  -scheme ZoneCoachAI \
  -destination 'platform=iOS Simulator,name=iPhone 15'
```

Build the watch app from Xcode with an Apple Watch simulator or paired device.

## Validate Shared Logic On Windows

Swift for Windows can compile and test the shared coaching and zone logic, but it cannot build iOS, watchOS, SwiftUI, HealthKit, or WatchKit app targets.

Install the Windows-side toolchain:

```powershell
winget install --id Swift.Toolchain --source winget --accept-package-agreements --accept-source-agreements
winget install --id Microsoft.VisualStudio.2022.BuildTools --source winget --accept-package-agreements --accept-source-agreements --override "--quiet --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
```

Run the shared tests:

```powershell
.\scripts\test-windows-shared.ps1
```

Run every Windows-safe check:

```powershell
.\scripts\test-windows-all.ps1
```

## HealthKit Notes

HealthKit authorization and live workout collection require iOS/watchOS runtime validation. The shared manager currently returns sample dashboard data after authorization so the UI can be developed quickly. The next production step is replacing `HealthKitManager.loadTrainingSnapshot()` with real queries for weekly workouts, heart-rate samples, resting heart rate, HRV, and VO2 max.

## AI Coaching Notes

`CoachingService` is intentionally protocol-based. The current app uses `MockCoachingService` locally. Production OpenAI calls should go through a backend or another secure secret strategy; do not ship API keys inside the iOS app.

## Safety

ZoneCoachAI provides general fitness coaching, not medical advice. The app should continue to warn users to stop training and seek professional help if they feel chest pain, dizziness, unusual shortness of breath, or other concerning symptoms.
