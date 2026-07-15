import { LocalDatabase } from '../data/LocalDatabase';
import { LeaveRequest, LeaveStatus } from '../model/AttendanceModels';
import { NotificationService } from './NotificationService';

export class LeaveService {
  static submitLeave(studentId: string, courseId: string, reason: string): LeaveRequest {
    const leave: LeaveRequest = {
      id: `leave-${new Date().getTime()}`,
      studentId: studentId,
      courseId: courseId,
      reason: reason,
      status: LeaveStatus.PENDING,
      applyTime: LeaveService.nowTime()
    };
    LocalDatabase.addLeave(leave);
    NotificationService.push('请假申请', '申请已提交，等待教师审批');
    return leave;
  }

  static approve(leaveId: string, approver: string, comment: string): LeaveRequest | undefined {
    const leave: LeaveRequest | undefined = LocalDatabase.updateLeave(leaveId, {
      status: LeaveStatus.APPROVED,
      approveTime: LeaveService.nowTime(),
      approver: approver,
      comment: comment
    });
    if (leave) {
      NotificationService.push('请假审批结果', '你的请假申请已通过');
    }
    return leave;
  }

  static reject(leaveId: string, approver: string, comment: string): LeaveRequest | undefined {
    const leave: LeaveRequest | undefined = LocalDatabase.updateLeave(leaveId, {
      status: LeaveStatus.REJECTED,
      approveTime: LeaveService.nowTime(),
      approver: approver,
      comment: comment
    });
    if (leave) {
      NotificationService.push('请假审批结果', '你的请假申请已驳回');
    }
    return leave;
  }

  private static nowTime(): string {
    const now: Date = new Date();
    const hour: string = now.getHours().toString().padStart(2, '0');
    const minute: string = now.getMinutes().toString().padStart(2, '0');
    return `${hour}:${minute}`;
  }
}

