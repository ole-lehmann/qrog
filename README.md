# Qrog 🐸

## The autonomous post-quantum AI security agent.

It doesn't just scan for bugs. It detects, patches, hardens, and verifies your codebase against classical exploits and quantum-era threats.

Qrog is an AI-powered autonomous security agent designed to work directly inside your repositories. Give it a codebase, a CVE report, or an encryption audit target, and Qrog maps the attack surface, plans cryptographic and security remediations, patches vulnerabilities, runs exploit simulations, and iterates until every check passes.

From legacy web applications to high-throughput distributed backends, Qrog is built to turn natural-language security directives into hardened, verifiable, quantum-resistant code.

```text
QROG // AUTONOMOUS POST-QUANTUM SECURITY ENGINE

[ SECURITY TARGET RECEIVED ]
             |
             v
[ SCAN THE QUANTUM SWAMP ]
             |
             v
[ MAP ATTACK SURFACE & CRYPTO ]
             |
             v
[ PLAN SECURITY PATCHES ]
             |
             v
[ HARDEN & UPGRADE TO PQC ]
             |
             v
[ SIMULATE EXPLOITS & VERIFY ]
             |
             v
    All checks pass?
      /          \
    YES           NO
     |             |
     v             v
[ VERIFY ]  [ REMEDIATE & RETRY ]
     |
     v
[ PRESENT SECURITY DIFF ]
```

---

## 🧠 The Qrog Agent

Qrog is organized around a tool-using autonomous AI security agent with a verification-oriented defense cycle.

### 1. Quantum Swamp Scanner

Before modifying any code, Qrog performs a deep cryptographic and vulnerability reconnaissance of its environment.

It can inspect:
- Source files, ASTs, and dependency lockfiles (`package-lock.json`, `Cargo.lock`, `composer.lock`, `go.sum`)
- Vulnerable elliptic-curve and RSA primitives (Ed25519, ECDSA, X25519, RSA-2048) susceptible to Shor's algorithm
- Injection vectors, broken authentication flows, SSRF, XSS, and memory-safety flaws
- Secrets, hardcoded keys, TLS configurations, and API gateway policies
- Existing security test suites and CI/CD enforcement pipelines
- Git history and uncommitted changes for accidental secret exposure

The objective is to understand every attack vector and cryptographic dependency before touching the codebase.

### 2. Remediation & PQC Migration Planner

Qrog converts a natural-language security directive or vulnerability alert into a deterministic hardening plan.

Example:
> Audit all authentication endpoints for zero-day injection vectors and migrate legacy RSA/ECDSA JWT signing to NIST ML-DSA-65 post-quantum signatures.

The agent identifies the affected auth middleware, key management modules, dependencies, and integration tests before applying patches.

---

## ⚡ Zero-Day Defense & Breach Prevention

When deployed in production CI/CD pipelines or mission-critical infrastructure, Qrog includes built-in safeguards to prevent hacks, "harvest now, decrypt later" attacks, and service disruptions:

- **Harvest-Now-Decrypt-Later (HNDL) Shield:** Automatically flags and upgrades classical key exchanges and asymmetric signatures to NIST-standardized post-quantum primitives (**ML-KEM-1024**, **ML-DSA-65**, **SLH-DSA**).
- **Autonomous Exploit Sandboxing:** Synthesizes proof-of-concept exploit payloads inside an isolated sandbox to verify that patched vulnerabilities are completely neutralized before opening a pull request.
- **Zero-Regression Cryptographic Guardrails:** Ensures hybrid backwards-compatibility and validates latency/payload budgets so security hardening never breaks live client traffic.

---

## 🚀 Getting Started

### Installation

Install Qrog globally or as a security dev-dependency in your project:

```bash
npm install --save-dev @qrog/security-agent
```

### Configuration

Initialize the security policy configuration file in your project root:

```bash
npx qrog init
```

This creates a `qrog.yaml` configuration file where you can specify your target NIST PQC security level, AI model provider, exploit test runners, and automated PR gating rules.

---

## 💻 Usage

Run Qrog directly from your terminal by passing a security audit or hardening directive in natural language:

```bash
npx qrog harden "Eliminate SQL injection vectors in the billing API and upgrade TLS/key-exchange modules to hybrid X25519+ML-KEM-1024."
```

### Common Commands

- **`qrog harden "<directive>"`**: Executes a full autonomous vulnerability scan, PQC upgrade, exploit test, and verification cycle.
- **`qrog audit`**: Scans the repository for CVEs, exposed secrets, and quantum-vulnerable cryptography without modifying files.
- **`qrog verify`**: Runs simulated attack suites and cryptographic compliance checks against current patches.

---

## ⚙️ How It Works Under the Hood

1. **Threat & Crypto Indexing:** Qrog builds a semantic dependency and data-flow graph of your codebase to trace untrusted user inputs and weak cryptographic primitives.
2. **Isolated Sandbox Execution:** All code patches and simulated exploit tests execute inside a locked-down sandbox with instant rollback if builds or invariants fail.
3. **Adversarial Verification Loop:** If static analyzers, fuzzers, or exploit tests detect a bypass, Qrog analyzes the failure trace, tightens the patch, and re-runs verification until the attack surface is sealed.

---

## 👥 Authors

- **Max Marchione** — [@maxmarchione](https://github.com/maxmarchione)
- **Ole Lehmann** — [@Ole-Lehmann](https://github.com/Ole-Lehmann)

---

## 📄 License

This project is open-source software licensed under the [MIT License](LICENSE).
