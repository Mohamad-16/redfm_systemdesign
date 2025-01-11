
# Link API status
- [X] profile service
  - [X] station_details
  - [X] show_details
- [ ] show service
  - [ ] station_details
- [ ] station service
  - [ ] show_details
- [ ] event service
  - [ ] station_details
  - [ ] artist_profile_details
- [ ] poll service
  - [ ] station_details
- [ ] media service
  - [ ] station_details
- [ ] content service
  - [ ] Redline
    - [ ] station_details
  - [ ] web_story
    - [ ] station_details
- [ ] contest service
  - [ ] station_details

# Link Trigger API Status
- Station service
  - [X] rj_details
  - [ ] show_details
- Show service
  - [ ] rj_details
  - [ ] station_details
- Master service
  - [ ] station_details
- Profile service
  - [ ] station_details
  - [ ] show_details
- Event service
  - [ ] station_details
  - [ ] artist_profile_details
- Poll service
  - [ ] station_details
- Media service
  - [ ] station_details
- Content service
  - [ ] Redline
    - [ ] station_details
  - [ ] web_story
    - [ ] station_details
- Contest service
  - [ ] station_details


# Link API sample format
## profile service
post /link
- payload 
    ```json
    {
        "type": "station",
        "station": {
            "uid": 1,
            "stationId": 1,
            "stationName": "Station 1"
        },
        "profiles": [
            {
                "uid": 1,
                "profileId": 1,
                "profileName": "Profile 1"
            },
            {
                "uid": 2,
                "profileId": 2,
                "profileName": "Profile 2"
            }
        ]
    }
    ```
- payload 
    ```json
    {
        "type": "show",
        "show": {
            "uid": 1,
            "showId": 1,
            "showName": "Show 1",
            "timings": [{}]
        },
        "profiles": [
            {
                "uid": 1,
                "profileId": 1,
                "profileName": "Profile 1"
            },
            {
                "uid": 2,
                "profileId": 2,
                "profileName": "Profile 2"
            }
        ]
    }
    ```




