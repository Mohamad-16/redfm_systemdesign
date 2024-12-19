# OpenAPI Specification Implementation Status

This document tracks the progress of implementing OpenAPI specifications for RedFM microservices.

## Completed Services

### 1. Station Service (01Station.dbml)
- ✅ Basic station management endpoints
- ✅ User role mapping
- ✅ Language management
- ✅ Update Station User Role APIs:
  - ✅ Add endpoint to get user's accessible stations
  - ✅ Add endpoint to get all roles for a user across stations
  - ✅ Remove unnecessary regionId filter from user-stations endpoint
  - ✅ Review and verify all role-related endpoints are properly documented

### 2. Show Service (02Show.dbml)
- ✅ Show management endpoints
- ✅ Show type management
- ✅ Station mapping
- ✅ Live chat integration
  - ✅ Added live chat status check in shows listing
  - ✅ Optional checkLiveChat parameter for performance
  - ✅ Show-specific live chat details
  - ✅ Zoom meeting link integration

### 3. Media Service (10Media.dbml)
- ✅ Media management endpoints
- ✅ Category management
- ✅ Tag management
- ✅ Episode management

### 4. Authentication Services
- ✅ CMS User Authentication (04CMSUserAuthentication.dbml)
- ✅ Subscriber Authentication

### 5. Event Service (07Event.dbml)
- ✅ Event management endpoints
- ✅ Event type management
- ✅ Event registration and details
- ✅ Location and venue management
- ✅ Promoter and artist integration
- ✅ Health and safety information

### 6. Contest Service (12Contest.dbml)
- ✅ Contest management endpoints
- ✅ Contest category management
- ✅ Participant registration
- ✅ Result declaration and winner management
- ✅ Location and address handling
- ✅ Contest voting API work

### 7. Poll Service (08Poll.dbml)
- ✅ Poll management endpoints
- ✅ Poll response handling
- ✅ Station and language filtering
- ✅ Results tracking
- ✅ Aligned with existing microservice

### 8. Quiz Service (13Quiz.dbml)
- ✅ Quiz management
- ✅ Question banks
- ✅ Participant responses and scoring

### 9. Content Service (11Content.dbml)
- ✅ Content management
- ✅ Content categorization
- ✅ Content scheduling
- ✅ Schema and path updates:
  - Changed article to redline
  - Updated path to `/v1/redline`
  - Fixed schema references

### 10. Engagement Service
- ✅ Created schemas for engagement, likes, and comments
- ✅ Implemented all CRUD endpoints
- ✅ Added pagination and filtering
- ✅ Integrated with bundled specification

### 11. Artist Profile Service
- ✅ Created schemas for artist profiles and artist types
- ✅ Implemented all CRUD endpoints
- ✅ Added pagination and filtering
- ✅ Integrated with bundled specification

### 12. Master Data Service 
- ✅ Created schemas for:
  - Country
  - State
  - City
  - Region
  - Language
  - Platform
  - Banner
  - Banner Page
  - Banner Section
  - SEO Keywords
  - Config
  - Genre
  - Event Category
  - Talent Hunt Category
- ✅ Implemented endpoints for:
  - ✅ Country (complete)
  - ✅ State (complete)
  - ✅ City (complete)
  - ✅ Region (complete)
  - ✅ Language (complete)
  - ✅ Platform (complete)
  - ✅ Banner (complete)
  - ✅ Banner Page (complete)
  - ✅ Banner Section (complete)
  - ✅ SEO Keywords (complete)
  - ✅ Config (complete)
  - ✅ Genre (complete)
  - ✅ Event Category (complete)
  - ✅ Talent Hunt Category (complete)

### 13. Profile Service (06Profile.dbml)
- ✅ Renamed artist_type to profile_type for better clarity
- ✅ Profile management endpoints
- ✅ Profile type management
- ✅ Interests management

### 14. Request Service (New)
- ✅ Request submission endpoints
  - ✅ Let's Collab requests
  - ✅ Studio Visit requests
  - ✅ Career requests
  - ✅ Contact Us requests
- ✅ Request status management
- ✅ Station and RJ mapping for requests

## Recent Updates
- ✅ Standardized language schema across all services
  - Consolidated language schema in Master Data Service
  - Removed duplicate schema from Station Service
  - Updated all references to use the master language schema
  - Ensured consistent field names and types
- ✅ Completed implementation of several Master Data endpoints:
  - Genre management
  - Event Category management
  - Talent Hunt Category management
  - Platform management
  - Banner and Banner Page management
  - Config management
- ✅ Favorites Functionality Implementation
  - ✅ Created favorite schema and request schema
  - ✅ Implemented favorite management endpoints:
    - POST /v1/subscriber/favorites: Add to favorites
    - GET /v1/subscriber/favorites: List favorites with pagination
    - GET /v1/subscriber/favorites/ids: Batch check favorite status
    - GET /v1/subscriber/favorites/{contentId}: Check single favorite status
    - DELETE /v1/subscriber/favorites/{contentId}: Remove from favorites
  - ✅ Added content type filtering (audio, video, episode)
  - ✅ Integrated pagination and sorting support
  - ✅ Added proper error responses and validation
- ✅ Banner Schema Updates
  - ✅ Added global weightage system for banner prioritization
    - Replaced per-station weightage with global weightage (1-n)
    - Higher weightage means higher priority
    - Updated DBML and OpenAPI schemas to be consistent
  - ✅ Improved banner status management
    - Using status enum (Draft/Active) instead of separate flags
    - Kept isLive as separate boolean flag
    - Updated all related schemas (banner.yaml, banner-create.yaml, banner-update.yaml)
- ✅ Contest API Improvements
  - ✅ Made contest status updates more RESTful
    - Removed non-RESTful `/contest/start-voting` endpoint
    - Added PATCH `/contest/{id}` endpoint to update contest status
    - Support all contest status transitions (Draft, Published, Registration, Shortlisting, Voting, Completed)
    - Updated paths/index.yaml to reflect these changes

## Database Updates
- ✅ Standardized timestamp defaults to use now() instead of CURRENT_TIMESTAMP
- ✅ Renamed customer table to subscriber for consistency
- ✅ Added session management tables for CMS authentication
- ✅ Added request_submissions table for handling various request types

## Next Steps
- [ ] Review and update authentication/authorization flows
- [ ] Add validation rules for request/response schemas
- [ ] Document error responses for all endpoints
- [ ] Add rate limiting specifications
- [x] Review Events API payload against DBML schema (07Event.dbml):
  - [x] Verify all JSON fields match DBML structure:
    - event_type_details
    - language_details
    - geo_coordinates
    - country_details
    - state_details
    - city_details
    - venue_gallery_image
    - banner_details
    - artist_profile_details
    - faq_details
    - flashback_gallery
    - linked_events
  - [x] Check field constraints (varchar lengths, required fields)
  - [x] Validate datetime formats for all date/time fields
  - [x] Ensure proper handling of booking_price decimal type
  - [x] Verify status enum values match DBML defaults
- [x] Update Media Service Episode Playlist:
  - [x] Enhance list episodes endpoint with smart playlist logic:
    - When current episode is last: Return last N episodes (N = page limit)
    - When current episode is in middle: Return next N episodes (N = page limit)
  - [x] Use existing page size parameter as N for consistency
  - [x] Update episode ordering to ensure correct sequence
  - [x] Add episode sequence tracking in DBML
  - [x] Update API documentation for playlist behavior
  - [x] Add example responses for different playlist scenarios
  - [x] Consider adding previous/next episode navigation endpoints
- [x] Update Content Service naming:
  - [x] Change content->article to content->redline in schemas and endpoints
  - [x] Update related documentation and references
  - [x] Verify all dependent services still work with new naming
  - [x] Review Redlines implementation against UX design:
    - [x] Compare all fields in DBML with UX mockups
    - [x] Verify required fields match UX form requirements
    - [x] Check field types align with UX input components
    - [x] Validate enum values match UX dropdowns
    - [x] Ensure all UX features have corresponding API endpoints
    - [x] Review pagination and sorting requirements
    - [x] Check filter options match UX search/filter components
- [ ] Update Contest Status Management:
  - [ ] Add contest phase status field in DBML:
    - Registration Open
    - Voting Open
    - Winner Declared
  - [ ] Update API schemas to include phase transitions
  - [ ] Add validation to ensure only one contest per phase
  - [ ] Add endpoints for phase transitions:
    - Start/End Registration
    - Start/End Voting
    - Declare Winners
  - [ ] Update participant status to match phases:
    - Pending
    - Shortlisted
    - Rejected
  - [ ] Add constraints to prevent invalid state transitions
  - [ ] Update documentation for contest lifecycle management
- [ ] Integrate favorites with Media Service episode list
- [ ] Add favorite count tracking
- [ ] Implement caching for favorite status checks
- [ ] Add bulk favorite/unfavorite operations
- [ ] Complete the contest API refactoring
  - [ ] Review other contest endpoints for RESTful compliance
  - [ ] Update related documentation and examples
- [ ] Review and standardize error responses across all APIs
- [ ] Add validation rules for banner weightage system
- [ ] Update API documentation with examples for common use cases

## OpenAPI Changes

### Role Management Endpoints
- Added new endpoint `/v1/station/{stationId}/user/{userId}/roles` to get all roles for a user at a station
- Removed GET method from `/v1/station/{stationId}/user/{userId}/role/{roleId}` endpoint
- Updated security requirements to use `cmsAuth`

### SEO Keywords
- Removed SEO keywords management endpoints:
  - Removed `/v1/seo-keywords` endpoints
  - Removed `/v1/seo-keywords/{id}` endpoints
  - Removed SEO keywords schema definitions
- SEO keywords are now handled as a simple array of strings in the station schema

### Schema Updates
- Updated station schema to use `seoKeywords` array of strings instead of `seoKeywordsDetails` object
- Removed `SeoKeyword` and related schemas
- Standardized schema property names to use camelCase

## Schema Alignment Issues

### Database Schema (DBML) vs OpenAPI Mismatches
1. ✅ ID Field Types:
   - DBML: Using `bigserial` for all IDs
   - OpenAPI: Updated from UUID to integer type with int64 format in:
     - Country schema
     - State schema
     - City schema
   - Remaining schemas still need to be updated

2. ⚠️ Required Fields Mismatches:
   - Country: countryCode, countryName not marked as required
   - Banner: Missing required fields for bannerName, bannerImageUrl
   - State: stateName not marked as required
   - City: cityName marked as required ✅
   - Event Category: categoryName not marked as required
   - Talent Hunt Category: categoryName not marked as required

3. ⚠️ Field Constraints:
   - Missing varchar length constraints in API specs:
     - Country: country_code(5), country_name(100)
     - State: state_name(250)
     - City: city_name(250) ✅
     - Platform: platform_name(500)
     - Language: language_name(250), language_code(5)
     - Banner: banner_name(1000)
     - Event Category: category_name(1000)
     - Talent Hunt Category: category_name(1000)
     - SEO Keywords: keyword(1000)

4. ⚠️ JSON/JSONB Fields:
   - Need to update OpenAPI specs to use JSONB type for:
     - Banner: country_details, state_details, city_details, seo_keywords_details

5. ✅ Schema Cleanup:
   - Removed non-existent region-related fields from City schema
   - Removed unnecessary audit fields not present in DBML from City schema

### Action Items
1. Continue updating OpenAPI specs to match DBML:
   - [x] Fix ID types in Country schema
   - [x] Fix ID types in State schema
   - [x] Fix ID types in City schema
   - [x] Fix ID types in remaining schemas (Station, Platform)
   - [x] Add streaming platforms listing in Master schema
   - [x] Clean up non-existent fields (region) from City schema
   - [x] Clean up non-existent fields from other schemas
   - [x] Add missing required field constraints
   - [x] Add correct varchar length constraints
   - [x] Update JSON field definitions to match JSONB structure
   
2. Audit Fields Standardization:
   - [x] Removed unnecessary audit fields from City schema
   - [x] Review and remove unnecessary audit fields from other schemas
   - [x] Keep audit fields only for tables that need change tracking
   - [x] Remove audit fields from constant/lookup tables

## Enum Values Standardization (2024-12-11)

The following enum values have been standardized between DBML and OpenAPI schemas:

### Common Status Fields
- Used in: Shows, Media, Events, Polls, Content, Artist Profile
- Values: `Draft`, `Active`

### Media Related
- Media Type: `Audio`, `Video`
- Status: `Draft`, `Active`

### Contest Related
- Participant Status: `Pending`, `Shortlisted`, `Rejected`

### Customer Related
- Subscription Type: `reminder`, `newsletter`
- Feedback Type: `site`, `event`, `feedback`
- Request Type: `Studio_Visit`, `Song_Request`
- Content Type: `audio`, `video`, `playlist`

### Show Related
- Status: `Draft`, `Active`
- Added `isLive` boolean flag

All enum values now match exactly with what's specified in the DBML comments, ensuring consistency across the entire codebase.

## Design Decisions and Principles

### Authentication and Authorization
- JWT-based authentication for both CMS users and subscribers
- Role-based access control (RBAC) implementation
- CMS users have an `isAdmin` flag for elevated privileges
- Station-specific user roles through mapping tables

### Data Structure
- Normalized database design with proper relationships
- Mapping tables for many-to-many relationships
- Consistent use of UUIDs for primary keys
- Soft delete implementation where applicable

### API Design
- RESTful principles followed consistently
- Standard response format using `ApiResponse` schema
- Proper error handling and status codes
- Pagination support for list endpoints
- Consistent naming conventions across services

### Schema Simplification
- Removed fields not present in DBML files
- Focused on essential attributes for each entity
- Maintained backward compatibility
- Used common patterns across similar entities

## Security Considerations
- All endpoints secured with appropriate authentication
- Role-based authorization for sensitive operations
- Input validation at API level
- Rate limiting considerations
- Secure file upload handling for media

## Testing Strategy
- Endpoint documentation includes example requests/responses
- Schema validation through OpenAPI specification
- Security testing through authentication flows
- Performance considerations for paginated endpoints

## Future Considerations
- Integration with external services
- Caching strategy implementation
- Analytics and monitoring
- Service scaling and performance optimization

## Development Guidelines
- Follow RESTful best practices
- Maintain consistent documentation
- Ensure backward compatibility
- Consider performance implications
- Keep security at the forefront

## Legend
- ✅ Completed
- ⏳ Pending
- 🚧 In Progress
- ❌ Blocked

## Notes
- Implementation follows the order of DBML files
- Each service implementation includes schemas, endpoints, and security configurations
- All endpoints follow RESTful principles and include proper documentation
- Authentication is handled via JWT tokens
- All services follow consistent patterns for CRUD operations
- Implemented soft delete functionality across all services
- Added proper validation and error handling
- Maintained audit fields for tracking changes

## Prompt Status

### Completed
1. Event API and Schema
   - Created DBML and SQL schema for events
   - Defined OpenAPI spec for event endpoints
   - Updated venue structure with name, address, and coordinates
   - Renamed table from `live_event` to `event`
   - Added event linking for recurring events

2. Contest API and Schema
   - Created DBML and SQL schema for contests
   - Defined OpenAPI spec for contest endpoints
   - Added voting functionality:
     - POST `/v1/contest/vote` endpoint
     - Rate limiting and security controls
     - Vote tracking and response schemas
     - Error handling for various scenarios

3. Event Flashback Gallery [✓]
   - [x] Added `linkedEvents` array to event schema to link recurring events (e.g. Southside Story 2025 links to 2024, 2023, 2022)
   - [x] Simplified API endpoints:
     - GET `/v1/event/flashback` - Get flashbacks across all events
     - GET `/v1/event/{eventId}/flashback` - Get flashbacks from linked events
   - [x] Added comprehensive API documentation explaining:
     - Random selection of flashbacks
     - Historical event linking
     - Media type filtering
   - [x] Updated database schema to support event linking
   - [x] Removed unnecessary complexity in favor of direct event linking

### Notes
- All APIs follow RESTful principles
- Authentication and authorization implemented
- Documentation maintained in OpenAPI format

### CMS Authentication Flow Enhancement
- Updated user registration process:
  - Super admin creates user with OTP (no initial password)
  - User verifies email and OTP for first-time login
  - User sets password after successful OTP verification
  - Password reset requires admin to set new OTP
- API endpoints updated:
  - `/v1/cms/register`: Super admin creates user with OTP
  - `/v1/cms/verify-email`: User verifies email
  - `/v1/cms/verify-otp`: User verifies OTP
  - `/v1/cms/set-password`: User sets password after OTP verification