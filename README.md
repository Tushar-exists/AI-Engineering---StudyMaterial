# AI engineering notes

My notes on how LLM systems work and how to build them well, written as **interview-style answers from memory** after each study session, then checked against sources.

## Topics

| # | Topic | Notes |
|---|---|---|
| 1 | How LLMs work: tokens, embeddings, attention, the transformer, KV cache, sampling, LoRA, quantization, serving | [notes/01-llms.md](notes/01-llms.md) |
| 2 | Prompts, context engineering, structured outputs, tool calling | notes/02-prompts-tools.md |
| 3 | Search: BM25, dense retrieval, hybrid search, RRF, vector indexes | notes/03-retrieval.md |
| 4 | The RAG pipeline: chunking, embedding, retrieval, reranking, generation | notes/04-rag.md |
| 5 | Advanced RAG: query rewriting, contextual retrieval, corrective RAG, GraphRAG | notes/05-advanced-rag.md |
| 6 | Agents: the agent loop, LangGraph, MCP, failure modes | notes/06-agents.md |
| 7 | Evaluation: golden sets, LLM-as-judge, agreement, confidence intervals | notes/07-evaluation.md |
| 8 | Security and guardrails: prompt injection, OWASP LLM Top 10 | notes/08-security.md |
| 9 | AI system design: worked designs with latency and cost budgets | notes/12-system-design.md |

## Format of every note
```
## <question an interviewer would ask>
<my answer, written from memory first>
**Follow-ups to expect:** ...
```
