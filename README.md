# Adaptive AI Tutor 🎓

**An intelligent, interactive learning application built with Java, JavaFX, and Large Language Models (LLMs).**

Adaptive AI Tutor is a desktop-based learning application designed to make studying more interactive, personalized, and engaging. It combines traditional software development concepts with emerging AI technologies to explore how Large Language Models and adaptive learning techniques can support students throughout their learning journey.

Rather than simply providing answers, the application aims to support understanding through explanations, guided practice, document-based question answering, quizzes, and personalized revision.

---

## 🎯 Project Objective

The objective of this project was not merely to build another AI tutor or claim to develop the most advanced AI agent. It was an opportunity for our team to move beyond theoretical knowledge and gain practical experience by developing a complete application.

Through this project, we explored:

- **Java:** Applying object-oriented programming and software development principles.
- **JavaFX:** Designing and developing interactive desktop interfaces.
- **JDBC and SQLite:** Understanding database connectivity, data persistence, and SQL operations.
- **Large Language Models:** Exploring how LLMs can be integrated into real-world applications.
- **AI Agents:** Experimenting with intelligent interactions and AI-powered learning workflows.
- **Adaptive Learning:** Exploring how learning progress, mastery, and revision schedules can be used to personalize education.

The real achievement was not just the application itself, but the technical knowledge and hands-on experience gained throughout its development.

## ✨ Features

### 1. AI-Powered Learning Assistant
- Interact with an AI tutor using natural language.
- Ask questions and receive explanations.
- Explore concepts through conversational learning.
- Use different tutoring approaches and learning modes.

### 2. Document-Based Learning (RAG)
- Use personal study materials as a knowledge source.
- Retrieve relevant information from uploaded and indexed documents.
- Generate answers using retrieved document content as context.
- Combine document retrieval with LLM-generated explanations.

### 3. Adaptive Learning
- Track learning progress across topics.
- Monitor topic mastery.
- Adjust learning activities according to progress.
- Support personalized revision through spaced repetition.

### 4. Quizzes and Practice
- Practice concepts through quizzes.
- Evaluate understanding.
- Track learning performance.
- Identify topics that may need additional attention.

### 5. Flashcards and Revision
- Create and review flashcards.
- Reinforce previously learned concepts.
- Use spaced repetition to support long-term retention.

### 6. Learning Progress Management
- Organize subjects and topics.
- Maintain individual learning records.
- Track progress and mastery over time.

### 7. User Management
- User registration and login.
- Secure password hashing.
- Persistent user-specific learning data.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Java 21 | Core application development |
| JavaFX | Desktop user interface |
| FXML | UI layout definition |
| CSS | Interface styling |
| SQLite | Local database |
| JDBC | Database connectivity |
| Maven | Dependency and project management |
| Ollama | Local LLM runtime |
| Llama 3.2 (3B) | Language model |
| Java HTTP Client | Communication with the LLM API |
| JUnit 5 | Unit testing |
| Logback | Application logging |

## 🏗️ Application Architecture

The application follows a layered architecture to separate user interface logic, application functionality, database operations, and AI integration.

```text
                 USER
                   |
                   v
          +------------------+
          |    JavaFX UI     |
          |  FXML + CSS      |
          +------------------+
                   |
                   v
          +------------------+
          |   Controllers    |
          | Handle UI Events |
          +------------------+
                   |
                   v
          +------------------+
          |    Services      |
          | Application Logic|
          +------------------+
              /         \
             /           \
            v             v
   +---------------+  +----------------+
   | Repositories  |  |  AI Integration|
   | JDBC + SQLite |  | Ollama + LLM   |
   +---------------+  +----------------+
            |             |
            v             v
   +---------------+  +----------------+
   |   Database    |  |  AI Responses   |
   |    SQLite     |  |  and Context    |
   +---------------+  +----------------+
```

### Main Components

- **Controller Layer:** Handles user interactions and connects the interface with application logic.
- **Service Layer:** Contains the core business logic, learning workflows, and application operations.
- **Repository Layer:** Handles database queries and persistent data operations using JDBC.
- **Model Layer:** Defines the application's data structures and entities.
- **AI Layer:** Handles communication with the LLM, prompt construction, and AI-related functionality.
- **Utility Layer:** Provides shared functionality such as database management, session handling, and navigation.

---

## 🧠 How the AI Integration Works

The application uses Ollama to run a Large Language Model locally.

The basic interaction flow is:

1. The user submits a question through the JavaFX interface.
2. The controller forwards the request to the appropriate service.
3. The service prepares the input and relevant learning context.
4. The AI integration layer constructs a prompt.
5. The prompt is sent to the locally running Ollama model through an HTTP API.
6. The model generates a response.
7. The response is returned and displayed in the application.

### Knowledge Sources

The application works with two primary knowledge sources:

**1. Model Knowledge**

The LLM uses knowledge learned during its training to generate responses.

**2. User Documents**

The Retrieval-Augmented Generation (RAG) workflow retrieves relevant content from indexed study materials and supplies it to the LLM as additional context.

*Note: The current implementation uses the model's pretrained knowledge and indexed user documents. Live internet search is not included in this version.*

---

## 🗄️ Database

The application uses SQLite as its local relational database.

JDBC (Java Database Connectivity) acts as the bridge between the Java application and SQLite.

The database supports persistent storage of application information, including:

- User accounts.
- Subjects and topics.
- Learning progress and topic mastery.
- Quiz-related information.
- Flashcards and revision information.
- Indexed learning resources.

SQLite allows the application to operate without requiring a separately hosted database server.

---

## 🚀 Getting Started

### Prerequisites

Make sure the following are installed:

- Java Development Kit (JDK 21)
- IntelliJ IDEA or another Java IDE
- Maven
- Ollama

### 1. Clone the Repository

```bash
git clone <repository-url>
```

Navigate into the project directory:

```bash
cd adaptive-ai-tutor
```

### 2. Install Ollama

Download and install Ollama from:

https://ollama.com/

### 3. Download the Language Model

Open a terminal and run:

```bash
ollama pull llama3.2:3b
```

Make sure Ollama is running locally.

### 4. Build the Project

From the project root directory:

```bash
mvn clean install
```

### 5. Run the Application

```bash
mvn javafx:run
```

Alternatively, open the project in IntelliJ IDEA, load the Maven dependencies, and run the JavaFX application entry point.

---

## 🔐 Security and Configuration

- User passwords are stored as secure hashes rather than plain text.
- Database operations use JDBC prepared statements where applicable.
- The local Ollama integration does not require an external API key.
- User data is stored in the local SQLite database.

---

## 📚 Concepts Explored

This project provided practical exposure to several concepts:

| Concept | What We Explored |
|---|---|
| Object-Oriented Programming | Classes, objects, encapsulation, abstraction, and modularity |
| JavaFX | Stages, scenes, layouts, controls, events, and FXML |
| JDBC | Connections, prepared statements, result sets, and SQL operations |
| Database Design | Relational data storage and persistence |
| HTTP APIs | Sending requests and receiving responses |
| JSON | Structuring and parsing API data |
| LLM Integration | Prompt construction and model communication |
| RAG | Document retrieval and context-based generation |
| Adaptive Learning | Topic mastery and spaced repetition |
| Software Architecture | Layering and separation of responsibilities |

---

## 🔮 Future Enhancements

The project provides a foundation for further exploration and development.

Potential enhancements include:

- **Live Internet Search:** Integrate web-search APIs to provide current, externally sourced answers with citations.
- **Multi-Model Support:** Allow users to switch between different LLMs and AI providers.
- **Advanced AI Agents:** Develop agents capable of planning and coordinating multi-step learning activities.
- **Improved Personalization:** Adapt teaching methods based on individual learning patterns and performance.
- **Voice-Based Interaction:** Introduce speech-to-text and text-to-speech capabilities.
- **Enhanced Analytics:** Provide detailed insights into learning progress and performance.
- **Cloud Synchronization:** Enable access to learning data across multiple devices.

---

## 👥 Project Philosophy

**The Product Was Our Prototype. The Real Outcome Was What We Learned.**

This project represents our attempt to bridge the gap between classroom concepts and practical software development.

By building an application that brings together Java, JavaFX, databases, LLMs, and AI-based learning concepts, we explored how different technologies can work together to solve a real-world problem.

The application is not the end of that learning journey. It is a foundation for further experimentation, improvement, and exploration.

---

**Developed as a hands-on learning and exploration project.**

*Built with Java ☕ | JavaFX | SQLite | Ollama | AI*
