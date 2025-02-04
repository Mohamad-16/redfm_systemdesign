
# Link API status
- [X] profile service
  - [X] station_details
  - [X] show_details
- [X] show service
  - [X] station_details
  - [X] profile_details
- [X] station service
  - [X] show_details
- [X] event service
  - [X] station_details
  - [X] artist_profile_details
Not required
- [X] poll service
  - [X] station_details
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
  - [X] show_details
- Show service
  - [X] rj_details
  - [ ] station_details (not required)

- Profile service
  - [ ] station_details (not required)
  - [X] show_details



not required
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
- Event service
  - [ ] station_details
  - [ ] artist_profile_details
- Master service
  - [ ] station_details

# Link API sample format
## profile service
post /link
- payload 
    ```json
    {
        "type": "station",
        "action": "add", // add or remove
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
        "action": "add", // add or remove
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


# Link Trigger API format

```csharp

public class StationService : IStationService
{
    private readonly InternalAPI _profileServiceAPI;
    public StationService(
// ...
        IHttpClientFactory httpClientFactory,
        IJwtService jwtService,
// ...

        )
    {
       // ...
        _masterServiceAPI = new InternalAPI(
            httpClientFactory.CreateClient(),
            AppEnvironment.ServiceUrls.Master,
            jwtService);
        _profileServiceAPI = new InternalAPI(
            httpClientFactory.CreateClient(),
            AppEnvironment.ServiceUrls.Profile,
            jwtService);
       // ...

    }

// in create flow
public async Task<Models.Station> CreateAsync(Models.Station station)
    {
        station.CreatedAt = DateTime.UtcNow;
        station.IsDeleted = false;
        var createdStation = await _stationRepository.CreateAsync(station);
        await _profileServiceAPI.PostAsync<object>("v1/profile/link", new 
        {
            type = "station",
            action = "add",
            profiles = createdStation.RJDetails,
            station = new 
            {
                stationId = createdStation.Id,
                stationName = createdStation.Name
            }
        });
        return createdStation;
    }

// In update flow
    public async Task<Models.Station> UpdateAsync(Models.Station station)
    {
        var existingStation = await _stationRepository.GetByIdAsync(station.Id);
        if (existingStation == null || existingStation.IsDeleted)
            throw new KeyNotFoundException($"Station with ID {station.Id} not found");

    var differences = JsonDifferenceFinder.FindDifferences(existingStation.RJDetails, station.RJDetails, "profileId");
    await _profileServiceAPI.PostAsync<object>("v1/profile/link", new 
    {
        type = "station",
        action = "add",
        profiles = differences.Added,
        station = new 
        {
            stationId = station.Id,
            stationName = station.Name
        }
    });
    await _profileServiceAPI.PostAsync<object>("v1/profile/link", new 
    {
        type = "station",
        action = "remove",
        profiles = differences.Removed,
        station = new 
        {
            stationId = station.Id,
            stationName = station.Name
        }
    });
        station.UpdatedAt = DateTime.UtcNow;
        return await _stationRepository.UpdateAsync(station);
    }
// ...
}
```
