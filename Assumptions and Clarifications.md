Below are the clarifications raised during analysis of the requirements:

### User Management and Access related Questions and assumptions:

1. Will the role of the cms_user changes when they move from one station to another?<br>
   **Assumption**: The cms_user role will remain the same, however, the user will have access to the station for which they have been assigned.

2. Can a cms_user manage multiple stations at once?<br>
   **Assumption**: A cms_user can be assigned to multiple stations, and their access will depend on their assigned role.

3. How are cms_user roles managed if cms_user switches stations frequently?<br>
   **Assumption**: Role management is static, and station assignment can be changed without altering core permissions tied to the user.

4. What happens when a cms_user’s role changes, e.g., from editor to admin?<br>
    **Assumption**: The user will be able to access all the functionalities of the new role, and he will be logged out upon update when the role is changed, once re-login, the user will be able to access the system again.

5. What is the process for deactivating a cms_user or revoking their access?<br>
    **Assumption**: The cms_user will be deactivated or their access will be revoked, and they will not be able to access the system again.

6. What will happen if a user is removed from one station but remains active in another?<br>
    **Assumption**: The user’s access will only be revoked for the removed station, while their other station access remains unchanged.

7. How will user roles differ between station managers and regular users?<br>
    **Assumption**: Station managers will have higher-level permissions, allowing them to manage content and users at their respective stations.

8. Will there be a global admin who can access all stations and override station-specific settings?<br>
    **Assumption**: A global admin role will exist with the ability to manage all stations, override station-specific settings, and access all content.

9. Can different user types (e.g., admins, editors, guests) view and edit the same content?<br>
    **Assumption**: User access is controlled by role and permissions, allowing or restricting viewing and editing capabilities. If the details modified at same time then the data will be overridden.

### Show Management and Station Management related Questions and assumptions:

1. Will the content created in one station be shared across other stations?<br>
   **Assumption**: Content is station-specific.

2. How will scheduling of radio shows be handled across different time zones?<br>
   **Assumption**: Each station operates in its local time zone, and show scheduling will be managed accordingly.

3. What happens to historical content if a station is closed or merged with another?<br>
   **Assumption**: Historical content will be archived and remain accessible in a read-only format, even if the station is no longer active.

4. Will the template be defined for each station during the station creation or modification?<br>
    **Assumption**: The template will be dynamic, and the station manager will be able to select the template for their station.

5. How will the CMS handle the lifecycle of content, such as auto-archiving or deletion?<br>
    **Assumption**: The CMS currently does not have a mechanism to archive or delete content.

6. What will the workflow be for approving content before it goes live?<br>
    **Assumption**: A hierarchical approval workflow will be implemented, where content must pass through an editor and admin before being published.

7. Will there be a version control system for content edits in the CMS?<br>
    **Assumption**: Version control is currently not implemented, and revert changes is not available.

8. What happens if a show or event is canceled after it has been scheduled and advertised?<br>
   **Assumption**: The system will allow admins to cancel or reschedule events, and notify users via push notifications or email.

### Customer Insights related Questions and assumptions:

1. Should listeners be able to access content from all stations, or only their local station?<br>
   **Assumption**: Listeners can access content from all stations, but the homepage defaults to their local station based on geolocation.

2. How is the listener’s data tracked, and is it station-specific or global?<br>
   **Assumption**: Listener data is tracked globally but can be filtered by station for local insights.

3. How will listener preferences be personalized across different stations?<br>
   **Assumption**: Listener preferences will be tracked on a per-station basis but can be aggregated for a global profile.

4. Will there be a mechanism to track listener behavior, such as listening habits or content engagement?<br>
   **Assumption**: Listener behavior will be tracked, allowing insights into listening habits, such as favorite shows, times of engagement, and duration.

5. Can a customer request RJ visit to their station during any event or show?<br>
   **Assumption**: No, a customer can not request RJ visit to their station during any event or show.

### Artist Management related Questions and assumptions:

1. Can a RJ be assigned to multiple stations?<br>
   **Assumption**: A RJ can be assigned to multiple stations.

2. How will artist schedules be managed if they work for multiple stations?<br>
   **Assumption**: Artist schedules will be managed across stations, with the CMS ensuring no overlapping time slots unless permitted.

### CMS related Questions and assumptions:

1. How will the CMS handle the audit logs?<br>
    **Assumption**: The CMS will have a mechanism to log the changes made to the content.

2. How will user activity within the CMS be monitored?<br>
    **Assumption**: Audit logs will track all user actions within the CMS, including content changes, role assignments, and publication events.

3. How will the CMS manage updates to content after it’s been published?<br>
    **Assumption**: Content updates will require admin approval before becoming live.

### Reporting and Analytics related Questions and assumptions:

1. How will the data be aggregated and presented for each station?<br>
    **Assumption**: The data will be aggregated and presented in a user-friendly manner for each station.

2. How will the system handle analytics across different stations for global reports?<br>
    **Assumption**: The CMS will generate both station-specific and global analytics, allowing data to be aggregated.

3. Will there be a dashboard for station-specific and global statistics (e.g., listener engagement, content popularity)?<br>
    **Assumption**: Yes, dashboards will be available for both station-specific and global insights.

4. How will feedback and user responses be tracked across different stations?<br>
    **Assumption**: Feedback will be categorized by station, but a global report can be generated to aggregate responses.

5. How will content performance be measured across stations?<br>
    **Assumption**: Content performance analytics will include metrics such as listener engagement, views, likes, and shares, categorized by station.

6. Will there be an automated reporting system for daily, weekly, or monthly insights?<br>
    **Assumption**: Reports can be scheduled for daily, weekly, or monthly insights, with customizable filters for station-specific or global data.

### Contest Related Questions and Assumptions:

1. How will contest winners be selected?<br>
    **Assumption**: The CMS will handle the selection of contest winners, with options for poll-based, or poularity-based (likes, shares, views) selection.

2. How will contest winners be notified?<br>
    **Assumption**: The CMS will handle the notification of contest winners, through push notifications or email or contact details provided by the user upon registering for the contest.

3. Can registered users edit their contest details?<br>
    **Assumption**: No, registered users can not edit their contest details once registered.

4. Can registered users share the contest poll to their friends and family?<br>
    **Assumption**: Yes, registered users can share the contest poll to their friends and family and via social media.

5. Can listerners view the contest poll updates during the contest period?<br>
    **Assumption**: Yes, listeners can view the contest poll updates during the contest period.

6. Can listerners view the contest poll results after the contest period?<br>
    **Assumption**: Yes, listeners can view the contest poll results after the contest period.

### Engagement Related Questions and Assumptions:

1. Can users share content with others directly through the platform?<br>
    **Assumption**: Yes, listeners will be able to share content URL to social media.

### Event Related Questions and Assumptions:

1. Will there be a system for promoting upcoming events to listeners?<br>
    **Assumption**: The CMS will allow for event promotion through notifications and banners, both on the website and via email.

2. How will the CMS handle the RSVP process for events?<br>
    **Assumption**: The CMS will not allow for event RSVP through a dedicated form, with options for listeners to confirm their attendance.

3. Will event data be stored for future analysis or reporting?<br>
    **Assumption**: Only event details will be stored for future analysis and reporting.

### Poll Related Questions and Assumptions:

1. How will poll results be managed and displayed?<br>
    **Assumption**: Poll results will be displayed in real-time, and historical results will be available for analysis.

### Media Related Questions and Assumptions:

1. How will media uploads be managed for different stations?<br>
    **Assumption**: Each station will have its own media library.

2. Will media formats (e.g., audio, video, images) be standardized across stations?<br>
    **Assumption**: Standardized media formats will be enforced, but each station will be able to customize its media presentation through templates.

3. What will be the process for adding or removing media content?<br>
    **Assumption**: Media content will be added or removed based on station-specific requirements.

4. How will the CMS handle the metadata for media content?<br>
    **Assumption**: Metadata will be managed for each station, allowing for station-specific filtering and organization.

5. How will the CMS handle the media content permissions?<br>
    **Assumption**: Permissions will be managed for each station, allowing for station-specific media access.
