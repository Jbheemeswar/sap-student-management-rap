@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Projection View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_LEAVE_REQUESTA1 as projection on ZI_LEAVE_REQUEST
{

key RequestId,
    EmpId,
    LeaveType,
    FromDate,
    ToDate,
    NoOfDays,
    Reason,
    Status    
    
}
