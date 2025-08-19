# Blogging Platform API

A simple RESTful API with basic CRUD operations for a personal blogging platform.

## Overview

This project implements a complete blog management system with endpoints for creating, reading, updating, and deleting blog posts. The API follows REST conventions and provides comprehensive error handling.

## Learning Objectives

This project helps you understand:

- RESTful API design principles and best practices
- HTTP methods (GET, POST, PUT, DELETE) and their proper usage
- HTTP status codes and comprehensive error handling
- CRUD operations implementation
- Database integration and management
- API request validation and response formatting

## Features

- **Full CRUD Operations**: Create, read, update, and delete blog posts
- **Search Functionality**: Filter posts by search terms across title, content, and category
- **Validation**: Comprehensive input validation with detailed error messages
- **RESTful Design**: Follows REST conventions for consistent API behavior

## API Endpoints

The following operations are supported:

### Create Blog Post

**Endpoint**: `POST /posts`

**Description**: Create a new blog post

**Request Body**:
```json
{
  "title": "My First Blog Post",
  "content": "This is the content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"]
}
```

**Required Fields**:
- `title` (string): The blog post title
- `content` (string): The main content of the blog post
- `category` (string): Category classification for the post
- `tags` (array): Array of tags associated with the post

**Response**:

- **Success (201 Created)**:
```json
{
  "id": 1,
  "title": "My First Blog Post",
  "content": "This is the content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"],
  "createdAt": "2021-09-01T12:00:00Z",
  "updatedAt": "2021-09-01T12:00:00Z"
}
```

- **Error (400 Bad Request)**: Returns validation error messages

### Update Blog Post

**Endpoint**: `PUT /posts/{id}`

**Description**: Update an existing blog post

**Request Body**:
```json
{
  "title": "My Updated Blog Post",
  "content": "This is the updated content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"]
}
```

**Response**:

- **Success (200 OK)**:
```json
{
  "id": 1,
  "title": "My Updated Blog Post",
  "content": "This is the updated content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"],
  "createdAt": "2021-09-01T12:00:00Z",
  "updatedAt": "2021-09-01T12:30:00Z"
}
```

- **Error (400 Bad Request)**: Returns validation error messages
- **Error (404 Not Found)**: Blog post not found

### Delete Blog Post

**Endpoint**: `DELETE /posts/{id}`

**Description**: Delete an existing blog post

**Response**:
- **Success (204 No Content)**: Blog post successfully deleted
- **Error (404 Not Found)**: Blog post not found

### Get Single Blog Post

**Endpoint**: `GET /posts/{id}`

**Description**: Retrieve a specific blog post by ID

**Response**:

- **Success (200 OK)**:
```json
{
  "id": 1,
  "title": "My First Blog Post",
  "content": "This is the content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"],
  "createdAt": "2021-09-01T12:00:00Z",
  "updatedAt": "2021-09-01T12:00:00Z"
}
```

- **Error (404 Not Found)**: Blog post not found

### Get All Blog Posts

**Endpoint**: `GET /posts`

**Description**: Retrieve all blog posts with optional search filtering

**Query Parameters**:
- `term` (optional): Search term to filter posts by title, content, or category

**Examples**:
- `GET /posts` - Get all posts
- `GET /posts?term=tech` - Filter posts containing "tech" in title, content, or category

**Response**:

- **Success (200 OK)**:
```json
[
  {
    "id": 1,
    "title": "My First Blog Post",
    "content": "This is the content of my first blog post.",
    "category": "Technology",
    "tags": ["Tech", "Programming"],
    "createdAt": "2021-09-01T12:00:00Z",
    "updatedAt": "2021-09-01T12:00:00Z"
  },
  {
    "id": 2,
    "title": "My Second Blog Post",
    "content": "This is the content of my second blog post.",
    "category": "Technology",
    "tags": ["Tech", "Programming"],
    "createdAt": "2021-09-01T12:30:00Z",
    "updatedAt": "2021-09-01T12:30:00Z"
  }
]
```

**Note**: The search functionality performs a wildcard search across title, content, and category fields. No pagination, authentication, or authorization is required for this project.

## Technology Stack

You can implement this API using any programming language, framework, and database of your choice. Here are some recommended combinations:

### Backend Frameworks

| Language | Framework Options |
|----------|-------------------|
| JavaScript | Node.js with Express.js |
| Python | Flask or Django |
| Java | Spring Boot |
| Ruby | Ruby on Rails |
| PHP | Laravel or Symfony |
| C# | ASP.NET Core |

### Database Options

| Type | Database Options |
|------|------------------|
| SQL | MySQL, PostgreSQL, SQLite |
| NoSQL | MongoDB, CouchDB |

## Implementation Notes

- **No Authentication Required**: Focus on core CRUD functionality
- **No Pagination Needed**: Simple array responses are sufficient
- **Validation**: Implement proper input validation for all endpoints
- **Error Handling**: Return appropriate HTTP status codes and error messages
- **Search**: Use wildcard/pattern matching for the search term functionality

## Getting Started

1. Choose your preferred technology stack from the options above
2. Set up your development environment
3. Create the database schema for blog posts
4. Implement the API endpoints following the specifications
5. Test all endpoints with proper request/response validation

## Project Source

This project specification is from [roadmap.sh](https://roadmap.sh/projects/blogging-platform-api)