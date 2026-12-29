import { LightningElement, wire } from 'lwc';
import getCourses from '@salesforce/apex/CourseController.getCourses';

export default class CourseList extends LightningElement {
    courses;

    @wire(getCourses)
    wiredCourses({ data, error }) {
        if (data) {
            this.courses = data;
        } else if (error) {
            console.error(error);
        }
    }
}