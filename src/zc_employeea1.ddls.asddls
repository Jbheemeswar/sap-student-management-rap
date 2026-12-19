@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Projection View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_EMPLOYEEA1 as projection on ZI_EMPLOYEE43A1
{
key EmpId,
    EmpName,
    Department,
    Email
}

