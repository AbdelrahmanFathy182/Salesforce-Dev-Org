
public with sharing class CourseController {

    @AuraEnabled(cacheable=true)
    public static List<Course__c> getCourses() {
        return [
            SELECT Id, Name, Capacity__c,
                   Enrollment_Count__c, Seats_left__c,
                   Level__c, Start_Date__c, End_Date__c
            FROM Course__c
            ORDER BY Name
        ];
    }
}
