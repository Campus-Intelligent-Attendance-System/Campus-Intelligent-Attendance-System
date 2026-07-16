import { AttendanceStatus, LeaveStatus } from '../model/AttendanceModels';

export function attendanceStatusColor(status: AttendanceStatus): string {
  if (status === AttendanceStatus.PRESENT) {
    return '#1E8A5A';
  }
  if (status === AttendanceStatus.LATE) {
    return '#B7791F';
  }
  if (status === AttendanceStatus.ABNORMAL) {
    return '#C53030';
  }
  if (status === AttendanceStatus.LEAVE) {
    return '#5A4FCF';
  }
  return '#667085';
}

export function leaveStatusColor(status: LeaveStatus): string {
  if (status === LeaveStatus.APPROVED) {
    return '#1E8A5A';
  }
  if (status === LeaveStatus.REJECTED) {
    return '#C53030';
  }
  return '#B7791F';
}

@Component
export struct StatusPill {
  label: string = '';
  tone: string = '#2D5BFF';

  build() {
    Text(this.label)
      .fontSize(12)
      .fontColor(this.tone)
      .fontWeight(FontWeight.Medium)
      .padding({ left: 8, right: 8, top: 4, bottom: 4 })
      .backgroundColor('#F2F4F7')
      .borderRadius(6)
      .maxLines(1)
  }
}

