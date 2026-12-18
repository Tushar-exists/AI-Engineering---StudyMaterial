# How LLMs work

## How does attention work?
Attention lets each token decide how much to draw from every other token. Each token's embedding is projected by learned matrices into a query (what it's looking for), a key (what it contains) and a value (what it passes on). Query–key dot products are scaled by √d_k so the softmax doesn't saturate and kill gradients, then softmaxed into weights that sum to 1; the output is the weighted sum of the values: softmax(QKᵀ/√d_k)·V. In decoders, a causal mask sets future positions to −∞ so a token can't see ahead. Multi-head attention runs several smaller heads in parallel, each learning different relationships, then concatenates them and projects with W_O. The cost is O(n²) in sequence length, which is why long context is expensive.

**Follow-ups to expect:** Why √d_k exactly? What does each head learn? How does the KV cache change the cost of generating one more token?

## Why do LLMs miscount letters, as in "how many r's in strawberry"?
LLMs read tokens, not characters. "strawberry" becomes something like `str` + `awberry` (byte-pair encoding), each mapped to one ID, so individual letters aren't directly visible in the input. Counting characters needs information the input doesn't expose. It's a tokenization artifact, not a reasoning failure. Spelling the word out letter by letter makes each letter its own token, so the model can count; a code tool also works.

**Follow-ups to expect:** How does BPE build its vocabulary? Why do non-English languages often cost more tokens?

## What is the KV cache, and why does it make generation faster?
During generation, each new token's query attends to the keys and values of every earlier token. Those keys and values never change, so they are cached instead of running all past tokens back through the model at every step. Total work drops from roughly quadratic to one new token's work per step. Only K and V are cached: past queries are never needed again.

Prefill reads the whole prompt in one parallel pass and fills the cache, which sets the time to first token. Decode then adds one token per step, so latency grows linearly with output length. Prompt caching cuts prefill for a repeated prefix; streaming only makes the reply *feel* faster.

The cost is memory: about 0.5 MB per token for a 7B model in 16-bit (2 × layers × KV heads × head dim × bytes), so roughly 2 GB for one 4k-token sequence. That limits batch size and context length. Grouped-query attention, PagedAttention and a quantized KV cache reduce it.

**Follow-ups to expect:** Why is decode memory-bound? How does PagedAttention reduce waste? What does GQA trade away?

## What is an embedding?
A learned dense vector that captures meaning, so similar items sit close together and can be compared with cosine similarity. Unlike one-hot vectors, which treat every word as unrelated, related items share direction: "king" and "queen" appear in similar contexts, so training pulls them together, while "banana" ends up far away.

Embedding models are trained contrastively (InfoNCE or triplet loss): matching pairs are pulled together and hard negatives pushed apart. Transformer embeddings depend on context; a sentence or chunk vector comes from pooling token vectors (mean pooling or [CLS]).

In RAG, chunks are embedded offline and the query at run time, then the nearest chunks are found with an ANN index such as HNSW. Traps: never mix vectors from different models (changing model means re-embedding everything); embeddings blur exact strings like order IDs or error codes, so pair them with BM25 in hybrid search; similarity scores rank results but aren't probabilities. Choose a model by recall@k on your own queries, not by leaderboard rank.

**Follow-ups to expect:** Bi-encoder vs cross-encoder? How does HNSW work? How would you fine-tune an embedding model?
