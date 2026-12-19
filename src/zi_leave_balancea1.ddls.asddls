@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_LEAVE_BALANCEA1 as select from zleavebl43a1

{
    key emp_id as EmpId,
    total_leave as TotalLeave,
    used_leave as UsedLeave,
    available_leave as AvailableLeave

}
