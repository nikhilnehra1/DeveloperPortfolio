# API Interaction Summary

## What is a REST API?

A REST API allows different applications to communicate over HTTP and exchange data. It uses methods like GET, POST, PUT and DELETE to access and manage resources.

## HTTP Status Codes

- 200 OK: Request completed successfully.
- 404 Not Found: Requested resource does not exist.

## jq Filter Used

Command:
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- name: GitHub user's name.
- repos: Number of public repositories.
- followers: Number of followers.
- joined: Account creation date.
