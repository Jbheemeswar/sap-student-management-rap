@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Root View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_LEAVE_REQUEST as select from zleave_requesta1

{
    key request_id as RequestId,
    emp_id as EmpId,
    leave_type as LeaveType,
    from_date as FromDate,
    to_date as ToDate,
    no_of_days as NoOfDays,
    reason as Reason,
    status as Status
}
