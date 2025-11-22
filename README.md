
# Project Introduction
- English Explorer is a context-based English learning app that helps users discover useful vocabulary and everyday phrases tied to real-world environments (Cafe, Supermarket, Airport, Restaurant, Office). It combines pronunciation via TTS, topic-based lessons, and a Camera workflow to capture and save learning progress.

# Key Features
- Choose or detect context by location and get nearby suggestions.
- Suggest vocabulary and useful sentences per context.
- Themed lessons with category search.
- Camera UI for Scan/Live Translate and saving items to Journal.
- Text-to-Speech for pronunciation and playback in Journal.
- Onboarding, authentication, and profile management.

# Tech Stack
- Flutter with Provider for state management.
- Hive for local storage; Path Provider.
- Flutter TTS for pronunciation; Google Fonts.

# Value
- Learn English actively through real-life situations, reinforce memory with interaction, and track progress seamlessly.

# Upgrade Plan
- Foundations: Add suggestion blocks on Home/Lessons/Journal via a pluggable AiService with cached.
- On-device: Use OCR/object detection to surface context items with confidence-based mapping and simple ranking.
- Cloud (opt-in): Enable “Ask AI” and a lightweight tutor through a secure backend proxy with caching and guardrails.
- Speech & Personalization: Provide pronunciation feedback, translations by AI review