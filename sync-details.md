# Sync API status
- [X] Station Service
  - [X] rj_details
  - [X] show_details
  - [X] language_details
- [X] Show Service
  - [X] Show
    - [X] rj_details
    - [X] station_details
  - [X] Live Chat
    - [X] station_details
    - [X] rj_details
- [X] Customer Service
  - [X] request_submissions
    - [X] station_detail
    - [X] rj_detail
- [X] Master Service
  - [X] banner
    - [X] station_details
- [X] Profile Service
  - [X] profile
    - [X] station_details
    - [X] show_details
- [X] Event Service
  - [X] event
    - [X] station_details
    - [X] artist_profile_details
- [X] Poll Service
  - [X] poll
    - [X] station_details
- [X] Media Service
  - [X] media
    - [X] genre_details
    - [X] station_details
    - [X] artist_profile_details
    - [X] rj_profile_details
- [ ] Content Service
  - [X] content.redline
    - [X] station_details
  - [ ] content.web_story
    - [ ] station_details
- [X] Contest Service
  - [X] contest.talent_hunt
    - [X] station_details
    - [X] category_details


# sync trigger status
- [X] Station Service 
  - [X] station_details - name 
    - [X] Show service
    - [X] Customer Service
    - [X] Master Service
    - [X] Profile Service
    - [X] Event Service
    - [X] Poll Service
    - [X] Media Service
    - [X] Content Service 
    - [X] Contest Service
- [x] Profile Service
  - [x] profile_details - name
    - [x] Station Service
    - [x] Show Service
    - [x] Customer Service
    - [x] Event Service
    - [x] Media Service
- [x] Show Service
  - [x] show_details - name
    - [X] Profile Service
    - [X] Station Service
- [X] Master Service
  - [X] genre_details - name
    - [X] Media Service 
  - [X] talent_hunt_category_details - name
    - [X] Contest Service
  - [X] event_category_details - name
    - [X] Contest Service
# Sync API format
```json
// path : /sync
// method : POST
{
  "objectType": "STATION",
  "objectDetails": {
        "stationId": 1,
        "stationName": "Station 1" 
  }
}

{
  "objectType": "PROFILE",
  "objectDetails": {
        "profileId": 1,
        "profileName": "Profile 1" 
  }
}

{
  "objectType": "SHOW",
  "objectDetails": {
        "showId": 1,
        "showName": "Show 1",
        "timings": [
          {
            "startTime": "10:00 AM",
            "endTime": "11:00 AM",
            "days": [1, 2, 3, 4, 5]
          }
        ]
  }
}

{
  "objectType": "GENRE",
  "objectDetails": {
        "genreId": 1,
        "genreName": "Genre 1"
  }
}

{
  "objectType": "EVENT_CATEGORY",
  "objectDetails": {
        "categoryId": 1,
        "categoryName": "Category 1"
  }
}
{
  "objectType": "TALENT_HUNT_CATEGORY",
  "objectDetails": {
        "categoryId": 1,
        "categoryName": "Category 1"
  }
}



{
  "objectType": "LANGUAGE",
  "objectDetails": {
        "languageId": 1,
        "languageName": "Language 1"
  }
}
```