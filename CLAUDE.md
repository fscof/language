# Language Learning Tool

## Goal
Build a language learning system that grows over time. The core use case is: photograph a page from a Spanish book, send it to Claude, and have Claude extract underlined vocabulary words and store them in a database via an API.

## Current State
Early stage — building the foundation:
- Simple database to store vocabulary words
- API to read/write vocabulary entries

## Planned Workflow
1. User photographs a page in a Spanish book
2. Photo is sent to Claude (via the Claude app)
3. Claude identifies underlined words
4. Claude calls this API to insert those words into the vocabulary database

## Tech Stack
- Ruby (Sinatra via `app.rb`)
- SQLite database (`db/`)
- Models in `models/`
