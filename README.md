# Auditor Cortex: Deterministic Psychometric Evaluation for SLMs

> **Status:** Active Development (Transitioning to Open-Source)  
> **Core Focus:** Scalable Oversight, Computational Psychometrics, Multi-Agent Architectures

## Overview
As Small Language Models (SLMs) increasingly participate in multi-agent evaluation and supervision loops, standard zero-shot accuracy benchmarks fail to capture latent metacognitive behaviors, such as severity or leniency biases. 

The **Auditor Cortex** is an experimental framework designed to mathematically isolate these cognitive biases in evaluator agents. Instead of relying on traditional NLP metrics, this pipeline leverages the **Many-Facet Rasch Model** from **Item Response Theory (IRT)** to separate a model's true "ability" from its internal evaluator bias in a deterministic environment.

## Target Models & Infrastructure
This framework is optimized for hardware-constrained edge deployments, specifically targeting sub-1B parameter quantized models to balance Pareto efficiency and psychometric validity:
* **Gemma-3** 
* **SmolLM2** 

## Architectural Philosophy: Solving "Temporal Divergence"
A critical challenge in multi-agent ecosystems is the extreme fragility of reproducibility. Even with fixed local states, asynchronous interactions and minor dependency mismatches can cascade into entirely different agentic behaviors over time—a phenomenon observed here as "Temporal Divergence."

To guarantee mathematical observability:
1. **Strict Versioning:** Foundational execution libraries (specifically `torch` and `transformers`) are strictly pinned in the container environment.
2. **Deterministic State Logging:** Global seeds are enforced across all execution graphs to prevent state mutation.
3. **Quantitative Diversity Metrics:** Outputs are validated using Vendi Score and Zipfian Entropy to track semantic fidelity without breaking determinism.

## Setup & Reproducibility
The execution environment is fully containerized to prevent Temporal Divergence and ensure consistent execution graphs across nodes. Please refer to the `Dockerfile` for the precise system requirements and dependency pinning. 

*(Note: The core Python pipeline `irt_evaluator.py` is currently being sanitized for open-source release and will be pushed in upcoming commits).*