@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Root View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_EMPLOYEE43A1 as select from zemployee43a1

{
    key emp_id as EmpId,
    emp_name as EmpName,
    department as Department,
    email as Email
    
}
