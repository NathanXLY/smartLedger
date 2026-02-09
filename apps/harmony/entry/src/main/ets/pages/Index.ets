import webview from '@ohos.web.webview';
import { LedgerBridge } from '../bridge/DbBridge';

@Entry
@Component
struct Index {
  private controller: webview.WebviewController = new webview.WebviewController();
  private bridge: LedgerBridge = new LedgerBridge();

  aboutToAppear() {
    this.bridge.initStore();
  }

  build() {
    Column() {
      Web({
        src: $rawfile('index.html'),
        controller: this.controller,
        javaScriptAccess: true,
        domStorageAccess: true
      })
        .onPageFinish(() => {
          this.bridge.register(this.controller);
        });
    }
    .width('100%')
    .height('100%');
  }
}
