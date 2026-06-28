# ZoneCoachAI MVP Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a source-complete iPhone and Apple Watch Zone 2 AI coaching MVP with HealthKit boundaries, live workout UI, and mock AI coaching.

**Architecture:** Use SwiftUI app targets for iOS and watchOS with shared models and services. Keep HealthKit and AI behind protocols so the UI compiles with mock data and can be tested before device-only integrations are wired.

**Tech Stack:** SwiftUI, Observation, HealthKit, WatchKit, WatchConnectivity, XcodeGen, XCTest.

---

### Task 1: Project Skeleton

**Files:**
- Create: `project.yml`
- Create: `README.md`
- Create: `.gitignore`

- [ ] Add XcodeGen configuration with iOS and watchOS app targets, shared source groups, HealthKit capabilities, and test target.
- [ ] Add README commands for generating the Xcode project on macOS.
- [ ] Add ignore rules for generated Xcode and build artifacts.
- [ ] Run `xcodegen generate` on macOS and open the generated project.

### Task 2: Shared Domain

**Files:**
- Create: `Shared/Models/HeartRateZone.swift`
- Create: `Shared/Models/WorkoutSummary.swift`
- Create: `Shared/Models/TrainingSnapshot.swift`
- Create: `Shared/Services/ZoneCalculator.swift`
- Create: `Tests/ZoneCoachAITests/ZoneCalculatorTests.swift`

- [ ] Implement heart-rate zone status, workout summary, and training snapshot value types.
- [ ] Implement Zone 2 range calculation using resting heart rate, max heart rate, and a fallback age-based estimate.
- [ ] Add XCTest coverage for lower bound, upper bound, and in-zone status.

### Task 3: Coaching Boundary

**Files:**
- Create: `Shared/Coaching/CoachingService.swift`
- Create: `Shared/Coaching/MockCoachingService.swift`
- Create: `Shared/Coaching/CoachingPromptBuilder.swift`

- [ ] Define `CoachingService` with async recommendations from a `TrainingSnapshot`.
- [ ] Implement deterministic mock coaching for local UI.
- [ ] Build an OpenAI-ready prompt string without including direct identifiers.

### Task 4: HealthKit Boundary

**Files:**
- Create: `Shared/Health/HealthKitManaging.swift`
- Create: `Shared/Health/HealthKitManager.swift`
- Create: `ZoneCoachAI/Resources/Info.plist`
- Create: `ZoneCoachAIWatch/Resources/Info.plist`
- Create: `ZoneCoachAI/ZoneCoachAI.entitlements`
- Create: `ZoneCoachAIWatch/ZoneCoachAIWatch.entitlements`

- [ ] Define authorization and summary-loading methods.
- [ ] Implement HealthKit availability checks and authorization requests.
- [ ] Add HealthKit usage descriptions and entitlements.

### Task 5: iPhone App Shell

**Files:**
- Create: `ZoneCoachAI/App/ZoneCoachAIApp.swift`
- Create: `ZoneCoachAI/App/AppTab.swift`
- Create: `ZoneCoachAI/App/RootView.swift`
- Create: `ZoneCoachAI/Features/Dashboard/DashboardView.swift`
- Create: `ZoneCoachAI/Features/Coach/CoachView.swift`
- Create: `ZoneCoachAI/Features/History/HistoryView.swift`
- Create: `ZoneCoachAI/Features/Settings/SettingsView.swift`

- [ ] Build a four-tab SwiftUI shell.
- [ ] Add dashboard cards for weekly minutes, compliance, target zone, and recent workouts.
- [ ] Add a coach screen with the mock recommendation and safety disclaimer.
- [ ] Add settings controls for HealthKit authorization and AI coaching opt-in.

### Task 6: Apple Watch Workout Shell

**Files:**
- Create: `ZoneCoachAIWatch/App/ZoneCoachAIWatchApp.swift`
- Create: `ZoneCoachAIWatch/Features/Workout/WatchWorkoutView.swift`
- Create: `ZoneCoachAIWatch/Features/Workout/WorkoutSessionManager.swift`

- [ ] Build a watch workout screen with heart rate, zone range, elapsed time, and status.
- [ ] Add haptic cue routing for below, in-zone, and above-zone states.
- [ ] Add HealthKit workout session scaffolding for live heart-rate updates.

### Task 7: Validation

**Files:**
- Modify: `README.md`

- [ ] Run PowerShell syntax/file validation on Windows.
- [ ] On macOS, run `xcodegen generate`, build the iOS target, build the watchOS target, and run tests.
- [ ] Record any HealthKit/device-only validation gaps in README.

## Self-Review

The plan covers the approved design: original UI direction, HealthKit sync boundaries, Apple Watch live workout tracking, and AI trainer protocol scaffolding. No placeholder implementation tasks remain; production OpenAI calls are intentionally outside this MVP until a secure key/backend strategy is chosen.
