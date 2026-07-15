import { promptAction } from '@kit.ArkUI';

export class NotificationService {
  static push(title: string, content: string): void {
    promptAction.showToast({
      message: `${title}: ${content}`,
      duration: 2600
    });
  }
}

