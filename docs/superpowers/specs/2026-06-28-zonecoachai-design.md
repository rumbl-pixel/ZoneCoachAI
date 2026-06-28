# ZoneCoachAI Design

## Goal

ZoneCoachAI is an original iPhone and Apple Watch coaching app that helps users build aerobic fitness through Zone 2 training, HealthKit statistics, and AI-guided habits. It takes inspiration from the clarity and immediacy of modern heart-rate-zone apps while using its own name, UI, copy, structure, and assets.

## MVP Scope

- iPhone dashboard for weekly Zone 2 minutes, compliance, recent workouts, aerobic trend, and coach summary.
- Apple Watch live workout screen for heart rate, target zone, elapsed time, zone compliance, and haptic coaching cues.
- HealthKit authorization and service boundaries for reading heart-rate and fitness metrics and writing completed workouts.
- Manual post-workout notes and a coach prompt model that can feed an AI service.
- Mock coaching service for local development, with an OpenAI-ready protocol boundary.

## Architecture

The app uses SwiftUI with a shared domain layer. The iPhone target owns dashboard, history, coach, and settings views. The watchOS target owns live workout presentation and workout-session coordination. Shared code contains models, zone math, HealthKit abstractions, coaching protocols, and sample data.

Health and coaching services are protocol-shaped so the UI can run with previews and mock data before device-only HealthKit flows are tested. AI coaching is opt-in: health data stays on device unless the user enables external AI coaching.

## Product Flow

1. User opens the iPhone app and grants HealthKit permissions.
2. Dashboard shows weekly progress, recent workouts, and a short coaching recommendation.
3. User starts a Zone 2 workout on Apple Watch.
4. Watch displays current heart rate, target range, and haptic nudges when outside the target zone.
5. Completed workout syncs back to iPhone and updates history and coach context.
6. User can add a workout note and ask for a training recommendation.

## UI Direction

The visual language should be focused, high-contrast, and coach-forward:

- Large zone status and current heart rate during live workouts.
- Dense but readable fitness cards on iPhone.
- Accent colors that communicate status: green for in-zone, amber for below target, coral/red for above target.
- No copied brand marks, layouts, screenshots, or text from Zone2AI.

## Health And Safety

The app provides fitness coaching, not medical advice. Copy must avoid diagnosing disease or prescribing clinical treatment. The app should encourage users to stop training and seek professional advice if they feel chest pain, dizziness, unusual shortness of breath, or other concerning symptoms.

## Initial Technical Assumptions

- Minimum iOS: 17.0.
- Minimum watchOS: 10.0.
- Project generation via XcodeGen because scaffolding is being created on Windows.
- HealthKit and WatchConnectivity require device or simulator validation on macOS with Xcode.
- OpenAI integration is represented by a protocol and prompt builder in this iteration; production API calls should be added through a backend or secure secret strategy.
