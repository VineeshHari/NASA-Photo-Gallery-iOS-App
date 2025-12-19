# NASA Photo Gallery App (iOS)

An iOS application built using UIKit and Swift that displays NASA’s Astronomy Picture of the Day (APOD).

## Features
- Fetches APOD data using NASA public API
- Displays image or video with title, date, explanation, and copyright
- Date picker with validation (1995-06-16 to today)
- Full-screen image view with pinch-to-zoom
- Favorites 
- Image caching for performance
- Share functionality
- Error handling with retry mechanism
- Unit tests for ViewModel business logic

## Architecture
- MVVM (Model–View–ViewModel)
- Async/Await networking
- UIKit (Programmatic UI)

## Error Handling
- Network failures
- Invalid API responses
- Invalid date selections
- Missing media content
- Loading indicators and retry support

## Unit Tests
- XCTest-based unit tests
- Tests focus on ViewModel and business logic
- Date validation edge cases covered

## Requirements
- iOS 13+
- Xcode 15+
- Swift 5.9 / Swift 6 compatible

## How to Run
1. Clone the repository
2. Open in Xcode
3. Run on Simulator or Device
4. Press `Cmd + U` to run unit tests

## API Reference
https://api.nasa.gov/planetary/apod
