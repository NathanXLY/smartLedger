import webview from '@ohos.web.webview';
import relationalStore from '@ohos.data.relationalStore';
import fileio from '@ohos.fileio';
import { v4 as uuid } from './uuid';

type CreateEntryPayload = {
  text: string;
  llmEndpoint: string;
};

type ConfigPayload = {
  llmEndpoint: string;
};

export class LedgerBridge {
  private store: relationalStore.RdbStore | null = null;

  async initStore() {
    const context = getContext();
    const dbDir = context.databaseDir;
    await fileio.mkdir(dbDir);

    const config: relationalStore.StoreConfig = {
      name: 'ledger.db',
      securityLevel: relationalStore.SecurityLevel.S1
    };

    this.store = await relationalStore.getRdbStore(context, config);
    await this.store.executeSql(
      `CREATE TABLE IF NOT EXISTS ledger_entries (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        created_at TEXT NOT NULL
      )`
    );
    await this.store.executeSql(
      `CREATE TABLE IF NOT EXISTS settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )`
    );
  }

  register(controller: webview.WebviewController) {
    controller.addJavascriptInterface(
      {
        createEntry: async (payload: CreateEntryPayload) => {
          if (!this.store) {
            return null;
          }
          const entryId = uuid();
          const now = new Date().toISOString();
          await this.store.insert('ledger_entries', {
            id: entryId,
            title: payload.text,
            amount: 0,
            created_at: now
          });
          return { id: entryId, title: payload.text, amount: 0 };
        },
        updateConfig: async (payload: ConfigPayload) => {
          if (!this.store) {
            return;
          }
          await this.store.insert('settings', {
            key: 'llmEndpoint',
            value: payload.llmEndpoint
          }, relationalStore.ConflictResolution.ON_CONFLICT_REPLACE);
        }
      },
      'arkBridge'
    );
  }
}
