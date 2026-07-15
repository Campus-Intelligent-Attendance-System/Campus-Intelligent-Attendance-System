export class DeviceService {
  static getCurrentDeviceId(): string {
    return 'HW-MATE-60-001';
  }

  static getRiskDeviceId(): string {
    return 'UNKNOWN-DEVICE';
  }

  static matchDevice(expectedDeviceId: string, currentDeviceId: string): boolean {
    return expectedDeviceId === currentDeviceId;
  }
}

