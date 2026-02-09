<template>
  <main class="app">
    <header class="app__header">
      <h1>smartLedger</h1>
      <p>本地账本 · 自然语言记账 · HarmonyOS</p>
    </header>
    <section class="app__section">
      <label class="app__label" for="entry">自然语言输入</label>
      <textarea
        id="entry"
        v-model="entryText"
        placeholder="例如：今天午饭 28 元"
        class="app__input"
      />
      <div class="app__actions">
        <button type="button" @click="submitEntry">记一笔</button>
        <button type="button" @click="syncLlmConfig">更新 LLM 地址</button>
      </div>
    </section>
    <section class="app__section">
      <label class="app__label" for="llm">LLM 地址</label>
      <input id="llm" v-model="llmEndpoint" class="app__input" />
      <small>支持本机或局域网 HTTP 地址。</small>
    </section>
    <section class="app__section">
      <h2>最近记账</h2>
      <ul class="app__list">
        <li v-for="item in entries" :key="item.id">
          <span>{{ item.title }}</span>
          <strong>{{ item.amount }} 元</strong>
        </li>
      </ul>
    </section>
  </main>
</template>

<script setup lang="ts">
import { ref } from 'vue';
import { bridge } from './services/bridge';

const entryText = ref('');
const llmEndpoint = ref('http://127.0.0.1:8000');
const entries = ref<Array<{ id: string; title: string; amount: number }>>([]);

const submitEntry = async () => {
  if (!entryText.value.trim()) return;
  const payload = {
    text: entryText.value.trim(),
    llmEndpoint: llmEndpoint.value.trim(),
  };
  const created = await bridge.createEntry(payload);
  if (created) {
    entries.value.unshift(created);
    entryText.value = '';
  }
};

const syncLlmConfig = async () => {
  if (!llmEndpoint.value.trim()) return;
  await bridge.updateConfig({ llmEndpoint: llmEndpoint.value.trim() });
};
</script>

<style scoped>
.app {
  max-width: 720px;
  margin: 40px auto;
  font-family: "HarmonyOS Sans", "Noto Sans", sans-serif;
  color: #1f2933;
  display: grid;
  gap: 24px;
}

.app__header h1 {
  margin: 0 0 8px;
}

.app__section {
  background: #f8fafc;
  padding: 16px;
  border-radius: 12px;
}

.app__label {
  display: block;
  font-weight: 600;
  margin-bottom: 8px;
}

.app__input {
  width: 100%;
  min-height: 48px;
  padding: 12px;
  border: 1px solid #dce2e8;
  border-radius: 8px;
}

.app__actions {
  display: flex;
  gap: 12px;
  margin-top: 12px;
}

.app__actions button {
  padding: 10px 16px;
  border-radius: 8px;
  border: none;
  background: #2563eb;
  color: #fff;
  cursor: pointer;
}

.app__list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  gap: 8px;
}

.app__list li {
  display: flex;
  justify-content: space-between;
  padding: 8px 0;
  border-bottom: 1px solid #e5e7eb;
}
</style>
