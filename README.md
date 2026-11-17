# 🐸 Phrog

## The autonomous AI agent for PHP.

It doesn't just write PHP. It tests, debugs, fixes, and verifies it.

Phrog is an AI-powered coding agent designed to work directly inside PHP codebases. Give it a task, a bug report, or a failing test, and Phrog explores the repository, plans a solution, modifies the necessary files, runs verification tools, and iterates on its changes.

From legacy PHP applications to modern Laravel backends, Phrog is built to turn natural-language instructions into working, verifiable code.

```text
PHROG // AUTONOMOUS PHP ENGINE

[ TASK RECEIVED ]
       |
       v
[ EXPLORE THE SWAMP ]
       |
       v
[ UNDERSTAND THE CODE ]
       |
       v
[ PLAN THE CHANGES ]
       |
       v
[ WRITE PHP ]
       |
       v
[ RUN TESTS & LINT ]
       |
       v
  Tests pass?
   /       \
  YES       NO
   |         |
   v         v
[ VERIFY ] [ DEBUG & RETRY ]
   |
   v
[ PRESENT DIFF ]
```

---

## 🧠 The Phrog Agent

Phrog is organized around a tool-using AI agent with a verification-oriented execution cycle.

### 1. Swamp Scanner

Before changing code, Phrog investigates its environment.

It can inspect:
* Project files and directory structure
* `composer.json` and dependency configuration
* Routes, controllers, models, and middleware
* Existing tests and application entry points
* PHP version requirements and framework conventions
* Git status and existing uncommitted changes

The objective is to understand the project before touching it.

### 2. Task Planner

Phrog converts a natural-language request into an actionable plan.

Example:
> Add rate limiting to the public API endpoints and write tests for the new behavior.

The agent identifies the relevant middleware, routes, configuration, and test files before implementing the changes.

---

## ⚡ Reliability & Blackout Prevention

When deployed in high-traffic production environments or mission-critical systems, Phrog includes built-in safeguards to prevent service disruptions and system blackouts:

* **Circuit Breaker Integration:** Automatically detects cascading database failures or third-party API outages and halts runaway agent retry loops.
* **Safe-Zone Resource Guardrails:** Limits memory spikes and CPU throttling during intensive autonomous refactoring tasks or large-scale test suite executions.
* **Pre-Flight Traffic Impact Analysis:** Validates changes against staging configurations to ensure that heavy background jobs or automated code rollouts never starve production web workers.

---

## 🚀 Getting Started

### Installation

Install Phrog globally or as a dependency in your PHP project via Composer:

```bash
composer require --dev phrog/phrog-agent
```

### Configuration

Initialize the configuration file in your project root:

```bash
vendor/bin/phrog init
```

This creates a `phrog.yaml` configuration file where you can specify your preferred AI model, API keys, test runner commands, and custom linter rules.

---

## 💻 Usage

Run Phrog directly from your terminal by passing a task description in natural language:

```bash
vendor/bin/phrog run "Fix the pagination bug on the user dashboard controller and add a feature test for it."
```

### Common Commands

* **`phrog run "<task>"`**: Executes a full autonomous coding, testing, and debugging cycle.
* **`phrog plan "<task>"`**: Generates and displays the execution plan without modifying any code.
* **`phrog test`**: Runs the project's test suite and verifies environment compatibility.

---

## ⚙️ How It Works Under the Hood

1. **Context Gathering:** Phrog indexes relevant parts of your codebase to feed into its system prompt context window.
2. **Safe Sandbox Execution:** All file writes and terminal commands are executed securely with automatic rollback capabilities if critical linter or syntax errors occur.
3. **Iterative Feedback Loop:** If PHPUnit, Pest, or PHPStan reports a failure, Phrog automatically reads the stack trace, adjusts the code, and re-runs the checks until everything passes cleanly.

---

## 👥 Authors

* **Max Marchione** — [@maxmarchione](https://github.com/maxmarchione)
* **Ole Lehmann** — [@Ole-Lehmann](https://github.com/Ole-Lehmann)

---

## 📄 License

This project is open-source software licensed under the [MIT License](LICENSE).
