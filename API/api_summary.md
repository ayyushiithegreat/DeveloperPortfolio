# REST API summary

A REST API exposes resources at URLs. An HTTP GET request reads a resource and commonly returns structured data such as JSON that a client can parse.

The saved JSON responses were retrieved from their live endpoints in a browser. The terminal commands below reproduce the exercise.

```bash
curl -fsS https://api.github.com/users/ayyushiithegreat -o API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
curl -fsS https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq length API/sample_posts.json
```

The jq object filter reads four fields and renames the output keys. jq length counts entries in the posts array.

```json
{
  "name": "ayushi",
  "repos": 26,
  "followers": 0,
  "joined": "2026-09-05T13:32:52Z"
}
```

JSONPlaceholder returned 100 posts. HTTP 200 indicates success. HTTP 404 means the requested resource was not found.

```bash
curl -s -o /dev/null -w '%{http_code}
' https://jsonplaceholder.typicode.com/posts/1
curl -s -o /dev/null -w '%{http_code}
' https://jsonplaceholder.typicode.com/posts/999999
```
