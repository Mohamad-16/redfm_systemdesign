# RedFM API - Common Query Parameters Guide

## Pagination
All list endpoints support pagination using these query parameters:

```typescript
interface PaginationParams {
  pageNumber?: number; // Default: 1, Min: 1
  pageSize?: number;   // Default: 20, Min: 1, Max: 100
}
```

Example usage:
```javascript
// Get first page with default size (20 items)
GET /v1/redline

// Get second page with 10 items per page
GET /v1/redline?pageNumber=2&pageSize=10
```

Response format:
```json
{
  "data": [...],
  "pagination": {
    "pageNumber": 2,
    "pageSize": 10,
    "totalCount": 45,
    "totalPages": 5
  }
}
```

## Sorting
Sort results using these parameters:

```typescript
interface SortParams {
  sortBy?: string;    // Field name to sort by
  sortOrder?: 'asc' | 'desc';  // Default: 'desc'
}
```

Example usage:
```javascript
// Sort by publishedAt in descending order (newest first)
GET /v1/redline?sortBy=publishedAt&sortOrder=desc

// Sort by title in ascending order (A to Z)
GET /v1/redline?sortBy=title&sortOrder=asc
```

Common sortable fields:
- `createdAt`
- `updatedAt`
- `title`
- `publishedAt`

## Filtering
Most list endpoints support common filter parameters:

```typescript
interface CommonFilters {
  isActive?: boolean;
  isFeatured?: boolean;
  countryId?: string;
  stateId?: string;
  cityId?: string;
  languageId?: string;
}
```

Example usage:
```javascript
// Get active and featured items
GET /v1/redline?isActive=true&isFeatured=true

// Filter by location
GET /v1/redline?countryId=1&stateId=5&cityId=23
```

## Combined Usage
You can combine pagination, sorting, and filtering:

```javascript
// Get second page of active items, sorted by publishedAt
GET /v1/redline?pageNumber=2&pageSize=10&isActive=true&sortBy=publishedAt&sortOrder=desc

// Get featured items from a specific location, sorted by title
GET /v1/redline?isFeatured=true&countryId=1&sortBy=title&sortOrder=asc
```

## Response Format
All list endpoints follow this response structure:

```typescript
interface ListResponse<T> {
  data: T[];
  pagination: {
    pageNumber: number;
    pageSize: number;
    totalCount: number;
    totalPages: number;
  };
}
```

Example response:
```json
{
  "data": [
    {
      "id": "1",
      "title": "Sample Redline",
      "publishedAt": "2024-12-14T05:16:29Z",
      "isActive": true,
      "isFeatured": false
    }
  ],
  "pagination": {
    "pageNumber": 2,
    "pageSize": 10,
    "totalCount": 45,
    "totalPages": 5
  }
}
```

Note: All timestamps are in ISO 8601 format (UTC).
