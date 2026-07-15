# 成员A：吴彦翔 - 核心逻辑分工

## 负责范围
成员A主要负责校园智能考勤系统的数据层和业务逻辑层，包含数据模型、本地模拟数据库、签到状态判定、请假状态流转、报表统计计算、定位与设备校验等核心能力。

## 核心文件
- entry/src/main/ets/model/AttendanceModels.ets：角色、课程、签到、请假、报表等数据模型。
- entry/src/main/ets/data/SeedData.ets：教师、学生、课程、考勤、请假等初始化演示数据。
- entry/src/main/ets/data/LocalDatabase.ets：本地数据仓库，负责登录查询、课程增删、签到会话、考勤记录和请假数据维护。
- entry/src/main/ets/services/AttendanceService.ets：教师发布签到、学生签到、迟到/缺勤/异常判定。
- entry/src/main/ets/services/LeaveService.ets：请假提交、通过、驳回等状态流转。
- entry/src/main/ets/services/ReportService.ets：按课程统计出勤率、异常数、缺勤数等报表数据。
- entry/src/main/ets/services/DeviceService.ets：设备标识匹配。
- entry/src/main/ets/services/LocationService.ets：签到定位距离计算。
- entry/src/main/ets/services/NotificationService.ets：通知提示封装。
- entry/src/main/ets/widget/AttendanceCard.ets：服务卡片数据展示。

## GitHub 提交建议
这个文件夹就是成员A可以单独提交的代码包。提交说明可以写：

feat: 完成考勤系统核心数据层与业务逻辑

## 答辩一句话
成员A负责系统核心业务代码，包括数据模型、本地数据库、签到时间窗口判定、异常校验、请假审批流转和统计报表计算。
