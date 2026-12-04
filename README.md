# Adaptive AI Tutor Agent 🎓

A college-level personal AI tutoring desktop application built with **JavaFX**, **Modular Core Java**, **SQLite**, and designed for local LLM integration with **Ollama**.

---

## Architecture Principles

1. **Closed-Loop Learning Paradigm:**
   $$\text{Diagnose} \longrightarrow \text{Teach} \longrightarrow \text{Assess} \longrightarrow \text{Analyze} \longrightarrow \text{Adapt} \longrightarrow \text{Repeat}$$
2. **Deterministic Brain vs. Pedagogical Voice:**
   - **Java Backend:** Handles all mastery scoring, spaced repetition (SM-2), accuracy tracking, and prerequisite recommendations.
   - **Local LLM (Phase 2):** Handles Socratic dialogue, conceptual explanations, hints, and quiz generation.
3. **Local First & Privacy Friendly:**
   - Single-file SQLite database stored in `~/.aitutor/tutor.db`.
   - Zero paid cloud dependencies or telemetry.

---

## Phase 1 Implementation Summary

- **Desktop Shell:** Polished modern navigation with responsive Sidebar, Topbar, and dynamic view swapping.
- **Authentication:** Local User Registration and Login with PBKDF2-HMAC-SHA256 password hashing.
- **SQLite Database:** Complete 12-table relational schema auto-initialized on first run with foreign keys and indexes.
- **Interactive Dashboard:** Live metrics (study time, mastered topics, revision needs, streak counter) and recent session activity table.
- **Test Simulation:** A "Simulate Test Session" button that writes directly to SQLite and updates the dashboard reactively.

---

## Phase 2 Implementation Summary (Conversational AI Tutor)

- **Ollama Integration (`LlmClient` & `OllamaClient`):** High-speed asynchronous NDJSON streaming via Java 21 `HttpClient` without third-party network wrappers.
- **Three Pedagogical Teaching Modes:**
  1. **🎯 Direct Answer Mode:** Clear, direct academic answers without unsolicited hints or counter-questions.
  2. **🦉 Socratic Tutor Mode:** Progressive guided discovery that breaks problems down and withholds the direct solution.
  3. **📖 Multi-Tier Explain Mode:** Dynamic conceptual depth selection (**Simple & Intuitive**, **Practical & Step-by-Step**, or **Deep Technical & Formal**).
- **Session & Message Lifecycle Persistence:**
  - Conversations and individual message turns stored in SQLite.
  - User messages saved immediately before model inference.
  - Assistant status lifecycle: `GENERATING` $\to$ `COMPLETED`, `INTERRUPTED`, or `FAILED`.
- **Active Cancellation ("Stop Generation"):** Halts token streams in real-time and preserves partial output buffers.
- **Diagnostics & Benchmarking:** In-app latency and speed testing measuring Time-To-First-Token (TTFT) and Tokens/Sec on local CPU.
- **Native Markdown & Code Syntax View:** Renders bold, headings, bullet points, and dark code snippets with a 1-click "Copy Code" button.

---

## Setting up Ollama for Local AI Inference

1. Download Ollama for Windows from [ollama.com](https://ollama.com).
2. Open a terminal and pull the recommended lightweight model:
   ```bash
   ollama run llama3.2:3b
   ```
3. Ensure the Ollama daemon is running in the background (`ollama serve` or system tray icon). The app will automatically detect it and show: `🟢 Ollama (llama3.2:3b) Online`.

---

## How to Run the Application

### Option A: Using the Convenience Script (Windows)
Double-click `run.bat` or run in PowerShell:
```powershell
.\run.ps1
```

### Option B: Using Maven Directly
Ensure your `JAVA_HOME` is set to JDK 21+ and execute:
```bash
mvn javafx:run
```

---

## Running Unit Tests
To run automated verification tests:
```bash
mvn test
```

