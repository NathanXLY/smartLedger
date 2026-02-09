export type LedgerEntry = {
  id: string;
  title: string;
  amount: number;
};

type CreateEntryPayload = {
  text: string;
  llmEndpoint: string;
};

type ConfigPayload = {
  llmEndpoint: string;
};

const getArkBridge = () => {
  return (window as unknown as { arkBridge?: Record<string, (...args: any[]) => Promise<any>> })
    .arkBridge;
};

export const bridge = {
  async createEntry(payload: CreateEntryPayload): Promise<LedgerEntry | null> {
    const arkBridge = getArkBridge();
    if (!arkBridge?.createEntry) {
      console.warn('Ark bridge not ready');
      return null;
    }
    return arkBridge.createEntry(payload);
  },
  async updateConfig(payload: ConfigPayload): Promise<void> {
    const arkBridge = getArkBridge();
    if (!arkBridge?.updateConfig) {
      console.warn('Ark bridge not ready');
      return;
    }
    await arkBridge.updateConfig(payload);
  },
};
