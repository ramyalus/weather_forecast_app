# Weather Forecast App

## Features

- Address lookup
- Geocoding
- Weather retrieval
- Current Temperature
- High/Low Temperature
- Extended Forecast
- 30 Minute Cache
- Cache Indicator
- RSpec Test Coverage

## Architecture

Controller
    ↓
ForecastCacheService
    ↓
GeocodingService
    ↓
WeatherService
    ↓
OpenWeather API

## Design Patterns

- Service Object Pattern
- Presenter Pattern
- Dependency Injection
- Single Responsibility Principle

## Scalability

- Redis Cache
- Stateless Services
- API Abstraction Layer
- Easy Provider Replacement

## Running

bundle install
rails db:create
rails s