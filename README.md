<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/readme/hero-dark.svg">
    <img src="assets/readme/hero-light.svg" alt="AI engineering notes: interview-style answers, written from memory" width="100%">
  </picture>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/LLMs-16181d?style=flat-square" alt="LLMs">
  <img src="https://img.shields.io/badge/RAG-16181d?style=flat-square" alt="RAG">
  <img src="https://img.shields.io/badge/Agents-16181d?style=flat-square" alt="Agents">
  <img src="https://img.shields.io/badge/Evals-16181d?style=flat-square" alt="Evals">
</p>

<p align="center">How LLM systems work and how to build them well. I write each answer from memory, then check it against sources.</p>

## Topics

| # | Topic | Notes |
|---|---|---|
| 1 | How LLMs work: tokens, embeddings, attention, the transformer, KV cache, sampling, LoRA, quantization, serving | [notes/01-llms.md](notes/01-llms.md) |
| 2 | Prompts, context engineering, structured outputs, tool calling | Coming |
| 3 | Search: BM25, dense retrieval, hybrid search, RRF, vector indexes | Coming |
| 4 | The RAG pipeline: chunking, embedding, retrieval, reranking, generation | Coming |
| 5 | Advanced RAG: query rewriting, contextual retrieval, corrective RAG, GraphRAG | Coming |
| 6 | Agents: the agent loop, LangGraph, MCP, failure modes | Coming |
| 7 | Evaluation: golden sets, LLM-as-judge, agreement, confidence intervals | Coming |
| 8 | Security and guardrails: prompt injection, OWASP LLM Top 10 | Coming |
| 9 | AI system design: worked designs with latency and cost budgets | Coming |

## Practice

SQL queries, one file per question: [sql/](sql/README.md)

## Format of every note
```
## <question an interviewer would ask>
<my answer, written from memory first>
**Follow-ups to expect:** ...
```

---

<p align="center"><sub>Built by <a href="https://github.com/Tushar-exists">Tushar Kumar Bhushan</a></sub></p>
