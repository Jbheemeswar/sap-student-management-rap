@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_student43a1
provider contract transactional_query 
 as projection on ZR_STUDENT43A1
{
key StudentId,
    StudentName,
    Course,
    Email
}
    
