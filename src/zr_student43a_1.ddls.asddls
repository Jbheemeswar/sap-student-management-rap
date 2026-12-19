@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_STUDENT43A_1 as select from zstudent_bj1

{
    key student_id as StudentId,
    student_name as StudentName,
    course as Course,
    email as Email
    
}
